# Venule

A small modal editor for the terminal, written in Blood, installed as `ven`. See `README.md`; plugins are in `docs/plugins.md`.

@AGENTS.md

## Commands
- `make test` (check and tests), `make build` (builds `out/ven`)
- `blood` is in `~/.blood/bin` if it is not on `PATH`.

## Layout
- One module per `.blood` file at the top level, its tests in `<module>_tests.blood`; entry point `main.blood`.
- `lua/` is the Lua interpreter for plugins, a package of its own.

## Git
- Branches: `<type>/<id>-<slug>`; commit subjects are plain sentences; PRs close their ticket with `Closes #<n>`. Agents open drafts and never merge or mark ready.

## Agent workflow
Ticket pipeline via the `harness` plugin: `/harness:ticket`, `/harness:work`, `/harness:review`, `/harness:work-on-comments`.
Project config: `.claude/harness.md`; overrides: `.claude/harness/`.
