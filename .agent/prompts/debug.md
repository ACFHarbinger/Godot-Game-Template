# Debug Prompt

**Intent:** Drive a systematic bug investigation following `.agent/rules/error_debug.md`.

## The Prompt

Investigate the following failure: [DESCRIBE SYMPTOM/ERROR]. Follow this process:

1. Reproduce it headlessly (`just build::run` or a targeted `just test::gdscript -- --tags=X`) — state the exact repro steps and, if RNG is involved, the seed.
2. If it's a regression, bisect to the introducing commit.
3. If it involves `core/src/cpp/`, get a native backtrace before speculating in GDScript terms.
4. Propose a fix, add a regression test that fails before and passes after, and confirm `just test::all` is otherwise unaffected.

Do not propose a fix before you have a reliable, minimal repro.
