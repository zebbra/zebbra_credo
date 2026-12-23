# zebbra_credo: dependency update runbook

`/zen-m:update-deps` runs the `hex-library` recipe with these facts.

- **Stack:** `hex-library`
- **Default branch:** `main`. A ruleset takes changes only through a pull request with a passing `Lint and test` check. A `chore(deps)` commit opens no release; Hex publishes when a release PR is merged.
- **Test command:** `mix format --check-formatted && mix compile --warnings-as-errors && mix test && mix credo --strict && mix deps.audit`, the steps of `.github/workflows/ci.yml`. No services needed.
- **Dependency-only files:** none, every diff lands through a pull request.
- **Out of scope:** the runtime, `erlang` and `elixir` in `.tool-versions`, which both workflows read, and the `elixir:` requirement in `mix.exs`. `zen-m:update-runtime` upgrades the pins; the requirement is raised by hand.

## Changelog review

- `credo`: the library is built on its internals, not only its public check API. Check `Credo.Plugin.prepend_task` and the `:validate_config` task in `lib/zebbra_credo.ex`, `Credo.Execution`, `Credo.SourceFile` and `Credo.Code` in `lib/zebbra_credo/add_checks.ex` and `lib/zebbra_credo/code.ex`, the `use Credo.Check` options in `lib/zebbra_credo/check/*.ex`, and `Credo.Test.Case` in `test/`. Also the new or changed default checks `mix credo --strict` now reports on `lib/`.
- `ex_doc`: the `docs/0` options in `mix.exs`; run `mix docs` once to confirm they still build.
- `mix_audit`: the `mix deps.audit` step in `.github/workflows/ci.yml`.

## Changes to the recipe

- **Step 4** also checks each `uses:` in `.github/workflows/*.yml` against the action's latest release (`gh release view --repo <owner>/<repo> --json tagName`). A newer release in the same major moves the SHA pin (`gh api repos/<owner>/<repo>/commits/<tag> --jq .sha`) and its `# vX.Y.Z` comment together. A new major is a decision for the user.
