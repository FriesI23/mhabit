# Copyright 2026 Fries_I23
# Licensed under the Apache License, Version 2.0.

import html
import importlib.util
import io
import json
import re
import string
import sys
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import parse_qs, urlsplit

import pytest

SCRIPT = Path(__file__).resolve().parents[1] / "bin" / "sync_donors.py"
SPEC = importlib.util.spec_from_file_location("sync_donors", SCRIPT)
TOOL = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = TOOL
SPEC.loader.exec_module(TOOL)

TIMELINE = "https://app.buymeacoffee.com/api/v1/timeline/project/minimal/3574194"
KAYAL_NOTE = (
    "Love this app. So simple to use yet insightful. Thank you for your service."
)
HISTORICAL_WIKI = """Thank you for supporting Table Habit.

| Date       | Name | Amount | Channel | Message |
| ---------- | ---- | ------ | ------- | ------- |
| 2026-11-11 | lg-eim          | USD 5 | ☕BMC    | Thanks for the quick fix on #690 webdav auth |
| 2025-11-15 | \\*\\*梅          | CNY 5 | 💰Alipay | A manually recorded donation |
| 2025-07-02 | philipp_mendoza | USD 5 | ☕BMC    | Existing message<br/>and line break |

<!-- bmc-donation-ids: 3713093, 10474312 -->

| Date       | Amount      | Channel | TxID          | Amount | Message |
| ---------- | ----------- | ------- | ------------- | ------ | ------- |
| 2024-09-23 | BNB 0.01793 | CRYPTO  | 0x90d7...bd04 |        |         |

> [1]: Keep other Wiki content intact.
"""


def donation(record_id=10694401, **overrides):
    return {
        "id": record_id,
        "type": 1,
        "visibility": 1,
        "created_at": "2026-12-08T02:22:16.000000Z",
        "psp_coffee_amount": "5.00",
        "psp_currency": "USD",
        "supporter": {"name": "Kayal"},
        "message_visibility": True,
        "supporter_message": {"note": KAYAL_NOTE},
        **overrides,
    }


def page(records, number=1, size=20, *, has_next=False):
    first = (number - 1) * size + 1
    return {
        "data": records,
        "links": {"next": f"{TIMELINE}?page={number + 1}" if has_next else None},
        "meta": {
            "current_page": number,
            "per_page": str(size),
            "from": first if records else None,
            "to": first + len(records) - 1 if records else None,
        },
    }


@pytest.fixture
def wiki(tmp_path):
    path = tmp_path / "Donors.md"
    path.write_text(HISTORICAL_WIKI, encoding="utf-8")
    return path


@pytest.fixture
def serve_timeline(monkeypatch):
    def serve(*responses):
        queries = []

        def fake_urlopen(request, **kwargs):
            url = urlsplit(request.full_url)
            assert url.scheme == "https"
            assert url.netloc == "app.buymeacoffee.com"
            assert url.path.rstrip("/") == urlsplit(TIMELINE).path
            query = parse_qs(url.query)
            queries.append(query)
            response = responses[int(query["page"][0]) - 1]
            if isinstance(response, Exception):
                raise response
            if isinstance(response, bytes):
                return io.BytesIO(response)
            data = json.dumps(response).encode()
            return io.BytesIO(data)

        monkeypatch.setattr(TOOL, "urlopen", fake_urlopen)
        return queries

    return serve


def donor_rows(text):
    return [
        line for line in text.splitlines() if line.startswith("| ") and "☕BMC" in line
    ]


def table_cells(row):
    return [cell.strip() for cell in re.split(r"(?<!\\)\|", row)[1:-1]]


def literal_text(value):
    escaped_punctuation = rf"\\([{re.escape(string.punctuation)}])"
    return html.unescape(re.sub(escaped_punctuation, r"\1", value))


@pytest.mark.parametrize("newline", ["\n", "\r\n"])
def test_adds_kayal_and_preserves_historical_rows(wiki, serve_timeline, newline):
    serve_timeline(
        page(
            [
                donation(),
                donation(
                    3713093,
                    supporter={"name": "@philipp_mendoza"},
                    message_visibility=False,
                    supporter_message=None,
                ),
                donation(10474312, supporter={"name": "Different API name"}),
            ]
        )
    )
    before = HISTORICAL_WIKI.replace("\n", newline)
    wiki.write_bytes(before.encode())
    assert TOOL.main([], wiki_path=wiki) == 0
    assert wiki.read_bytes() == before.encode()

    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    result = wiki.read_bytes().decode()
    rows = donor_rows(result)
    assert len(rows) == 3
    assert [literal_text(cell) for cell in table_cells(rows[0])] == [
        "2026-12-08",
        "Kayal",
        "USD 5",
        "☕BMC",
        KAYAL_NOTE,
    ]
    before_intro, before_table, before_rest = before.split(newline * 2, 2)
    intro, table, rest = result.split(newline * 2, 2)
    assert intro == before_intro
    assert rest == before_rest.replace(
        "3713093, 10474312", "3713093, 10474312, 10694401"
    )
    table_rows = table.split(newline)
    before_rows = before_table.split(newline)
    assert table_cells(table_rows[0]) == table_cells(before_rows[0])
    assert [table_cells(row) for row in table_rows[3:]] == [
        table_cells(row) for row in before_rows[2:]
    ]
    assert table_rows[3:] != before_rows[2:]

    unchanged = wiki.read_bytes()
    mtime = wiki.stat().st_mtime_ns
    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    assert wiki.read_bytes() == unchanged
    assert wiki.stat().st_mtime_ns == mtime


def test_reformats_offline_and_preserves_escaped_pipes_and_alignment(
    wiki, serve_timeline
):
    source = r"""Thank you for supporting Table Habit.

| Date | Name | Amount | Channel | Message |
| --- | :--- | ---: | :---: | --- |
| 2026-11-11 | lg-eim | USD 5 | BMC | Thanks for fixing WebDAV |
| 2025-11-15| Pat \| Lee  | CNY 5 | Alipay| `a \\| b`  |

<!-- bmc-donation-ids: 10474312 -->

| Channel | TxID |
| --- | --- |
| CRYPTO | 0x90d7...bd04 |
"""
    wiki.write_text(source, encoding="utf-8")
    queries = serve_timeline()

    assert TOOL.main(["--reformat"], wiki_path=wiki) == 0
    formatted = wiki.read_text(encoding="utf-8")
    intro, table, rest = formatted.split("\n\n", 2)
    original_intro, _, original_rest = source.split("\n\n", 2)
    assert (intro, rest) == (original_intro, original_rest)
    rows = table.splitlines()
    divider = table_cells(rows[1])
    assert [(cell.startswith(":"), cell.endswith(":")) for cell in divider] == [
        (False, False),
        (True, False),
        (False, True),
        (True, True),
        (False, False),
    ]
    assert table_cells(rows[3]) == [
        "2025-11-15",
        r"Pat \| Lee",
        "CNY 5",
        "Alipay",
        r"`a \\| b`",
    ]
    pipe_positions = {
        tuple(match.start() for match in re.finditer(r"(?<!\\)\|", row)) for row in rows
    }
    assert len(pipe_positions) == 1

    mtime = wiki.stat().st_mtime_ns
    assert TOOL.main(["--reformat"], wiki_path=wiki) == 0
    assert wiki.read_text(encoding="utf-8") == formatted
    assert wiki.stat().st_mtime_ns == mtime
    assert queries == []


def test_paginates_at_fixed_size_and_deduplicates_by_id(
    wiki, serve_timeline, monkeypatch
):
    monkeypatch.setattr(TOOL, "PAGE_SIZE", 2)
    timestamp = "2025-08-24T23:30:00-02:00"
    queries = serve_timeline(
        page(
            [donation(42, created_at=timestamp), donation(10474312)],
            size=2,
            has_next=True,
        ),
        page([donation(39, created_at=timestamp)], number=2, size=2),
    )
    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    assert queries == [
        {"page": ["1"], "per_page": ["2"]},
        {"page": ["2"], "per_page": ["2"]},
    ]
    result = wiki.read_text(encoding="utf-8")
    table_lines = result.splitlines()
    new_rows = [line for line in donor_rows(result) if "Kayal" in line]
    assert len(new_rows) == 2
    assert new_rows[0] == new_rows[1]
    assert "2025-08-25" in new_rows[0]
    assert table_lines.index(
        next(line for line in table_lines if "💰Alipay" in line)
    ) < (table_lines.index(new_rows[0]))
    assert "<!-- bmc-donation-ids: 39, 42, 3713093, 10474312 -->" in result


def test_removing_a_row_with_its_id_still_registered_does_not_republish(
    wiki, serve_timeline
):
    serve_timeline(page([donation()]))
    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    updated = wiki.read_text(encoding="utf-8")
    new_row = next(row for row in donor_rows(updated) if "Kayal" in row)
    edited = updated.replace(new_row + "\n", "").encode()
    wiki.write_bytes(edited)

    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    assert wiki.read_bytes() == edited


def test_only_public_one_time_donations_and_public_notes_are_used(
    wiki, serve_timeline, capsys
):
    serve_timeline(
        page(
            [
                donation(
                    101,
                    supporter={"name": None, "email": "unlisted@example.com"},
                    psp_currency="EUR",
                    psp_coffee_amount="3.25",
                    message_visibility=False,
                    supporter_message={"note": "hidden note"},
                ),
                donation(102, visibility=0, supporter={"name": "Hidden supporter"}),
                donation(103, type=2, supporter={"name": "Unrelated supporter"}),
            ]
        )
    )
    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    result = wiki.read_text(encoding="utf-8")
    assert [cell.strip() for cell in donor_rows(result)[0].split("|")[1:-1]] == [
        "2026-12-08",
        "Someone",
        "EUR 3.25",
        "☕BMC",
        "",
    ]
    assert "<!-- bmc-donation-ids: 101, 3713093, 10474312 -->" in result
    logs = capsys.readouterr()
    for value in (
        "hidden note",
        "Hidden supporter",
        "Unrelated supporter",
        "unlisted@example.com",
    ):
        assert value not in result
        assert value not in logs.out + logs.err


def test_external_markup_remains_literal_and_in_one_table_row(wiki, serve_timeline):
    display_name = "<b>Pat</b> & Taylor | <img>"
    first_line = "[link](https://example.com) | `snippet`"
    second_line = "<script>alert(1)</script>"
    third_line = "Text with www.example.org"
    serve_timeline(
        page(
            [
                donation(
                    supporter={"name": display_name},
                    supporter_message={
                        "note": f"{first_line}\r\n{second_line}\u2028{third_line}",
                        "video": "unlisted",
                    },
                )
            ]
        )
    )
    assert TOOL.main(["--apply"], wiki_path=wiki) == 0
    result = wiki.read_text(encoding="utf-8")
    row = donor_rows(result)[0]
    cells = re.split(r"(?<!\\)\|", row)[1:-1]
    assert len(cells) == 5
    assert literal_text(cells[1].strip()) == display_name
    assert (
        literal_text(cells[4].strip())
        == f"{first_line}<br/>{second_line}<br/>{third_line}"
    )
    for markup in (
        "<b>",
        "<img>",
        "<script>",
        "https://example.com",
        "www.example.org",
        "unlisted",
    ):
        assert markup not in result
    assert "<br/>" in cells[4]


@pytest.mark.parametrize(
    "failure",
    [
        HTTPError(TIMELINE, 403, "Forbidden", None, None),
        b"<html>Not a timeline</html>",
        {"data": [], "links": {}},
        page([donation(42, created_at="invalid")], number=2, size=1),
        page([donation(42)], number=3, size=1),
    ],
)
def test_partial_or_invalid_pagination_never_writes(
    wiki, serve_timeline, monkeypatch, failure
):
    monkeypatch.setattr(TOOL, "PAGE_SIZE", 1)
    serve_timeline(page([donation()], size=1, has_next=True), failure)
    original = wiki.read_bytes()
    assert TOOL.main(["--apply"], wiki_path=wiki) != 0
    assert wiki.read_bytes() == original
