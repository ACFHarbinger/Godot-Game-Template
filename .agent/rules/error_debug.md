# Rule: Debugging Conventions

**Scope:** Diagnosing failures in `game/` (GDScript runtime errors, physics glitches, GDExtension crashes).

## Enforced

1. Reproduce headlessly first if at all possible (`just build::run`, `just test::gdscript`) before opening the full editor — faster iteration, and confirms the bug isn't editor-only.
2. A GDExtension crash gets a native backtrace (`gdb`/`lldb` against the debug build) before speculating about the cause in GDScript — native crashes often manifest as a confusing GDScript-side symptom several frames away from the real fault.
3. `push_error()`/`push_warning()` over silent `return`/`null` for any failure a caller should know about — silent failure in a signal handler is nearly impossible to trace later.

## Rejected on sight

- A fix applied without first reproducing the failure in a test or a minimal repro scene.
- A caught error/exception swallowed with no `push_error()`/log line.
