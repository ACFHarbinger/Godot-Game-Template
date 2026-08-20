# CLI Generation Prompt

**Intent:** Generate a new `just` recipe consistent with this template's task-runner conventions.

## The Prompt

Add a `just` recipe for [DESCRIBE TASK] under the appropriate `tools/*/justfile` module (`build`, `test`, `validation`, `ci`, `docs`, `dev`, `helper`). Follow the existing conventions in that file:

1. Recipe names are kebab-case, invoked as `just <module>::<recipe>`.
2. Default variables (paths, binary names) are declared once near the top of the module's justfile, not repeated inline.
3. The root `justfile`'s `help` recipe gets a one-line entry for any recipe meant to be user-facing (internal/helper recipes prefixed `_` are exempt).
4. Prefer wrapping an existing `godot4`/CLI invocation over writing a new shell script, unless the logic is genuinely too complex for a one-liner.
