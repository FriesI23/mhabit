# Python tooling

Internal development scripts, managed with Poetry.

[select_ios_simulator.py](bin/select_ios_simulator.py) resolves the default
iPhone simulator destination for native XCTest on macOS. The iOS Make targets
run it through this Poetry environment; `IOS_TEST_DESTINATION` overrides it.

[fill_strings_from_arb.py](bin/fill_strings_from_arb.py) copies plain-text ARB
messages to missing native `.strings` keys using [JSON mappings](../../configs/l10n_strings_refs.json).
Existing values remain unchanged; missing source messages are skipped.
`--check` verifies without writing.

From the app root:

```sh
make sync-native-l10n
bash scripts/sync_native_l10n.sh --check
```

## Donor list

[sync_donors.py](bin/sync_donors.py) checks the public Buy Me a Coffee timeline.
From this directory, install the formatter and check for new donations:

```sh
poetry install --no-root
poetry run python bin/sync_donors.py
```

Pass `--apply` to add new donations and align the columns in
[Donors.md](../../docs/wiki/Donors.md) with `fmt-md-tables`. Use `--reformat` to
align the table locally without fetching donations. Keep a donation's ID in the
HTML comment if you manually remove its row so it stays off the list.

The [sync workflow](../../.github/workflows/sync-donors.yml) can be run manually
in dry-run mode to check the connection from GitHub Actions. To enable PR
creation, install a GitHub App on `FriesI23/mhabit` with read/write access to
Contents and Pull requests. Set the `DONOR_SYNC_APP_CLIENT_ID` repository
variable and the `DONOR_SYNC_APP_PRIVATE_KEY` repository secret. Merging its PR
triggers the existing Wiki publish workflow.

## Tests

Install the optional test dependencies from this directory:

```sh
poetry install --with test --no-root
```

Then run `make test-scripts` from the app or workspace root.
`make test-all` and `make aio-full` include these tests; CI keeps its existing
test entrypoints and does not run them.
