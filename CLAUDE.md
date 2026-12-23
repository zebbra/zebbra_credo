# CLAUDE.md

Credo checks for apps built on Ash and Phoenix, and a Credo plugin that enables them. The README documents each check and its params.

## Commands

```bash
mix deps.get                  # dependencies
mix test test/path_test.exs   # one file
bin/tests                     # everything CI checks
```

## Structure

- `lib/zebbra_credo/check/` holds the checks, one module each.
- `lib/zebbra_credo/add_checks.ex` merges them into the project's Credo config; `lib/zebbra_credo/presets/` holds the default rules.

## Rules

- A new or changed check comes with its tests and its README section, params included.
- Each check also works without the plugin, with `app:` as a check param.
- Branch off `main`. The pull request title becomes the release-please commit, see *Releasing* in the README.
