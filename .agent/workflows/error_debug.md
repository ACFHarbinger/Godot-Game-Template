# Workflow: Debugging a Failure

1. Reproduce headlessly (`just build::run` or the relevant `just test::gdscript` tag) — note the exact repro steps/seed before touching any code.
2. Bisect: does it reproduce on a clean `main`? If not, `git bisect` across the commits since it last worked.
3. For GDExtension crashes: rebuild with debug symbols (`just build::cpp` default is debug-friendly) and get a native backtrace before theorizing.
4. Fix, then confirm the original repro steps no longer trigger the failure — add a regression test if one doesn't already cover this path.
