# Skill: Systematic Bug Hunt

1. Reproduce headlessly first (`just build::run`, or the relevant test tag) — get an exact, minimal repro before touching code.
2. `git bisect` across recent commits if the bug is a regression from previously-working behavior.
3. For a GDExtension-side crash, get a native backtrace before theorizing (see `.agent/rules/error_debug.md`).
4. Fix, add a regression test proving the fix, then re-run the full suite (`just test::all`) to confirm nothing else regressed.
