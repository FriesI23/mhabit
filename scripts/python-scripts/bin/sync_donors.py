# Copyright 2026 Fries_I23
# Licensed under the Apache License, Version 2.0.

"""Append newly public Buy Me a Coffee donations to the project Wiki source."""

import argparse
import json
import re
import stat
import sys
from datetime import date, datetime, timezone
from decimal import Decimal
from http.client import HTTPException
from pathlib import Path
from tempfile import NamedTemporaryFile
from typing import NamedTuple, Optional, Sequence
from urllib.parse import parse_qs, urlsplit
from urllib.request import Request, urlopen

from fmt_md_tables import format_table

WIKI_PATH = Path(__file__).resolve().parents[3] / "docs/wiki/Donors.md"
TIMELINE_URL = "https://app.buymeacoffee.com/api/v1/timeline/project/minimal/3574194/"
PAGE_SIZE = 20
MAX_PAGES = 100

_TABLE_HEADER = re.compile(
    r"\| *Date *\| *Name *\| *Amount *\| *Channel *\| *Message *\|"
)
_TABLE_SEPARATOR = re.compile(r"\|(?: *:?-+:? *\|){5}")
_TABLE_PIPE = re.compile(r"(?<!\\)\|")
_ID_MARKER = "<!-- bmc-donation-ids:"
_CELL_ESCAPES = str.maketrans(
    {
        **{character: "\\" + character for character in "_*`~[]@#"},
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        "\\": "&#92;",
        "|": "&#124;",
    }
)
_LINE_BREAK = re.compile(r"\r\n|[\r\n\v\f\x1c-\x1e\x85\u2028\u2029]")
_AUTOLINK_PREFIX = re.compile(r"\b(?:https?://|www\.)", re.IGNORECASE)


class SyncError(ValueError):
    """A failed check with an error message suitable for CI logs."""


class Donation(NamedTuple):
    id: int
    created_at: datetime
    name: str
    amount: str
    note: str


def _read_donation(record: dict) -> Donation:
    created_at = datetime.fromisoformat(record["created_at"].replace("Z", "+00:00"))
    currency = record["psp_currency"]
    amount_text = str(record["psp_coffee_amount"])
    if (
        created_at.tzinfo is None
        or not re.fullmatch(r"[A-Z]{3}", currency)
        or not re.fullmatch(r"[0-9]+(?:\.[0-9]+)?", amount_text)
    ):
        raise ValueError
    amount = Decimal(amount_text)
    if amount <= 0:
        raise ValueError

    name = (record["supporter"] or {}).get("name")
    public_note = record["message_visibility"]
    if type(public_note) is not bool:
        raise ValueError
    note = (record.get("supporter_message") or {}).get("note") if public_note else None
    if any(value is not None and not isinstance(value, str) for value in (name, note)):
        raise ValueError

    if amount == amount.to_integral_value():
        amount_text = amount_text.split(".", 1)[0]
    return Donation(
        id=record["id"],
        created_at=created_at.astimezone(timezone.utc),
        name=(name or "").strip() or "Someone",
        amount=f"{currency} {amount_text}",
        note=note or "",
    )


def read_timeline() -> list[Donation]:
    """Read all pages before exposing records to the Wiki updater."""
    seen = set()
    donations = []
    for page in range(1, MAX_PAGES + 1):
        request = Request(
            f"{TIMELINE_URL}?page={page}&per_page={PAGE_SIZE}",
            headers={
                "Accept": "application/json",
                "User-Agent": "mhabit-donor-sync/1.0",
                "Origin": "https://buymeacoffee.com",
                "Referer": "https://buymeacoffee.com/",
            },
        )
        try:
            with urlopen(request, timeout=15) as response:
                payload = json.load(response, parse_float=Decimal)
            records, meta = payload["data"], payload["meta"]
            if (
                not isinstance(records, list)
                or not 0 < len(records) <= PAGE_SIZE
                or meta["current_page"] != page
                or str(meta["per_page"]) != str(PAGE_SIZE)
            ):
                raise ValueError
            for record in records:
                record_id = record["id"]
                kind = record["type"]
                visibility = record["visibility"]
                if any(
                    type(value) is not int for value in (record_id, kind, visibility)
                ):
                    raise ValueError
                if record_id <= 0 or record_id in seen:
                    raise ValueError
                seen.add(record_id)
                if kind == visibility == 1:
                    donations.append(_read_donation(record))

            next_link = payload["links"]["next"]
            if next_link is None:
                return donations
            # Continue with a fixed page size. BMC's next URL omits per_page.
            next_query = parse_qs(urlsplit(next_link).query)
            if len(records) != PAGE_SIZE or next_query.get("page") != [str(page + 1)]:
                raise ValueError
        except (OSError, HTTPException) as error:
            raise SyncError(f"Could not fetch BMC page {page}: {error}") from error
        except (
            AttributeError,
            KeyError,
            TypeError,
            ValueError,
            OverflowError,
        ) as error:
            raise SyncError(f"Invalid or incomplete BMC page {page}.") from error

    raise SyncError(f"BMC timeline exceeded {MAX_PAGES} pages.")


def _table_cell(text: str) -> str:
    # Use entities for pipes and backslashes so neither can affect table parsing.
    escaped = text.translate(_CELL_ESCAPES)
    escaped = _AUTOLINK_PREFIX.sub(
        lambda match: match[0].replace(":", r"\:").replace(".", r"\."), escaped
    )
    return _LINE_BREAK.sub("<br/>", escaped)


def _row_cells(line: str) -> list[str]:
    cells = _TABLE_PIPE.split(line.strip(" \t\r\n"))
    if len(cells) != 7 or cells[0] or cells[-1]:
        raise SyncError("Expected five cells in the Donors.md table row.")
    return [cell.strip(" \t") for cell in cells[1:-1]]


def update_wiki(
    text: str, donations: list[Donation], *, reformat: bool = False
) -> tuple[str, int]:
    """Insert missing rows and update their persistent ID list in one result."""
    lines = text.splitlines(keepends=True)
    headers = [
        i for i, line in enumerate(lines) if _TABLE_HEADER.fullmatch(line.strip())
    ]
    markers = [i for i, line in enumerate(lines) if line.startswith(_ID_MARKER)]
    if len(headers) != 1 or len(markers) != 1:
        raise SyncError("Expected exactly one donor table and one BMC ID marker.")
    marker_index = markers[0]
    marker = re.fullmatch(
        r"<!-- bmc-donation-ids:(?: ([1-9]\d*(?:, [1-9]\d*)*))? -->",
        lines[marker_index].rstrip("\r\n"),
    )
    if not marker:
        raise SyncError("Malformed BMC ID marker in Donors.md.")
    ids = [int(value) for value in (marker[1] or "").split(", ") if value]
    seen = set(ids)
    if len(seen) != len(ids):
        raise SyncError("Duplicate ID in the Donors.md marker.")

    header = headers[0]
    separator = header + 1
    if separator >= marker_index or not _TABLE_SEPARATOR.fullmatch(
        lines[separator].strip()
    ):
        raise SyncError("Missing donor table separator in Donors.md.")
    end = separator + 1
    rows = []
    while end < marker_index and lines[end].lstrip().startswith("|"):
        cells = _row_cells(lines[end])
        day = date.fromisoformat(cells[0])
        if rows and day > rows[-1][0]:
            raise SyncError("Expected a date-sorted donor table in Donors.md.")
        rows.append((day, cells))
        end += 1

    new_donations = sorted(
        (donation for donation in donations if donation.id not in seen),
        key=lambda donation: (donation.created_at, donation.id),
        reverse=True,
    )
    if not new_donations and not reformat:
        return text, 0

    newline = "\r\n" if lines[separator].endswith("\r\n") else "\n"
    for donation in new_donations:
        day = donation.created_at.date()
        cells = [
            str(day),
            _table_cell(donation.name),
            donation.amount,
            "☕BMC",
            _table_cell(donation.note),
        ]
        rows.append((day, cells))
        seen.add(donation.id)
    if new_donations:
        new_ids = ", ".join(str(record_id) for record_id in sorted(seen))
        lines[marker_index] = (
            f"{_ID_MARKER} {new_ids} -->" + lines[marker_index][marker.end() :]
        )
    rows.sort(key=lambda row: row[0], reverse=True)
    table = [
        _row_cells(lines[header]),
        _row_cells(lines[separator]),
        *(cells for _, cells in rows),
    ]
    lines[header:end] = [line + newline for line in format_table(table, sep_idx=1)]
    return "".join(lines), len(new_donations)


def _write_wiki(path: Path, original: bytes, updated: bytes) -> None:
    with NamedTemporaryFile(
        dir=path.parent, prefix=f".{path.name}.", delete=False
    ) as stream:
        temporary = Path(stream.name)
    try:
        temporary.write_bytes(updated)
        temporary.chmod(stat.S_IMODE(path.stat().st_mode))
        if path.read_bytes() != original:
            raise SyncError(
                "Donors.md changed during sync. Run again against the latest file."
            )
        temporary.replace(path)
    finally:
        temporary.unlink(missing_ok=True)


def main(argv: Optional[Sequence[str]] = None, *, wiki_path: Path = WIKI_PATH) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.set_defaults(apply=False)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument(
        "--dry-run",
        dest="apply",
        action="store_false",
        help="check for new donations (default)",
    )
    mode.add_argument("--apply", action="store_true", help="update Donors.md")
    mode.add_argument(
        "--reformat",
        action="store_true",
        help="format the donor table without fetching donations",
    )
    args = parser.parse_args(argv)

    try:
        donations = [] if args.reformat else read_timeline()
        original = wiki_path.read_bytes()
        updated, added = update_wiki(
            original.decode("utf-8"), donations, reformat=args.reformat
        )
        output = updated.encode("utf-8")
        if (args.apply or args.reformat) and output != original:
            _write_wiki(wiki_path, original, output)
    except (OSError, ValueError) as error:
        print(f"Donor sync failed: {error}", file=sys.stderr)
        return 1

    if args.reformat:
        print(
            "Formatted the donor table."
            if output != original
            else "Donor table already formatted."
        )
    else:
        action = "added" if args.apply else "pending"
        print(f"Scanned {len(donations)} public BMC donations, {added} {action}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
