# Harness config

Read by the `/harness:*` skills and briefs (see the plugin's CONVENTIONS.md). Owned by this project — edit freely.
To change a whole brief/adapter instead, copy it to `.claude/harness/<same path>` (it replaces the plugin file).

## Tracker
tracker: github    <!-- github | gitlab | linear -->
forge: github      <!-- github | gitlab (where the PRs/MRs live; Linear is a tracker only) -->
<!-- labels/priority scheme differing from the adapter's defaults go here -->

## Commands
<!-- blood is in ~/.blood/bin, which is not on PATH in every shell -->
test: `make test`
static: `~/.blood/bin/blood check`
format: 
build: `make build`
setup-worktree: `~/.blood/bin/blood pkg fetch`
test-affected: `~/.blood/bin/blood test {files}`

## Scripts
test_file_glob: `**/*_tests.blood`
red_check_test_cmd: `out=$("$HOME/.blood/bin/blood" test {files} 2>&1); rc=$?; echo "$out"; if echo "$out" | grep -q 'refused=[1-9]'; then echo 'compilation failed'; fi; exit $rc`
exclude_from_size: `:(exclude,glob)**/*_tests.blood` `:!package.lock`

## Branch & commits
branch types: fix|feature|refactor|chore
commit types: none. The subject is a plain sentence ("Switch between projects"), without a `type:` prefix, unlike the plugin's git rules.
max subject length: 72
ticket id in commit subject: no
Co-Authored-By: Claude <noreply@anthropic.com>

## Plan-first triggers
<!-- project-specific "this needs a plan first" cases, one per line -->
- A change to what is read from or written to disk: `config.toml`, `projects.toml`, sessions, recovery of unsaved changes.
- A change to the plugin API or manifest (`docs/plugins.md`), or to an existing key binding or command-line flag.
- Anything that can lose a user's text or files.

## Self-check
<!-- project-specific "no X" checks before each commit -->
- `~/.blood/bin/blood check` passes. `blood lint` already fails on existing code: add no new findings in the files you changed.
- A new or changed key, command or setting is described in `README.md`.

## Test conventions
<!-- what a good test looks like here -->
- Tests are in `<module>_tests.blood` beside the module.
- Never touch the real config folder, repositories or network; follow how the existing tests set up their files.

## Review triggers
<!-- project-specific "a human must review this PR" cases for /harness:triage-prs, one per line (paths in CODEOWNERS count already) -->
- Changes to `.github/workflows/`, `scripts/` or the `Makefile`.
- Changes to saving, loading or recovering files.

## Never
- Change dependencies without approval.
- Run `make release`, or push a `v*` tag.
