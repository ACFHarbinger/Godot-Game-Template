# Workflow: Reviewing a Change

1. Run `just check` locally (or confirm CI is green) before reading a single line of diff.
2. Read the diff domain-first: does it touch physics, AI, audio, or GDExtension boundaries? Open the matching `.agent/rules/*.md` and check each enforced item.
3. Classify every finding by severity (`.agent/AGENTS.md` §7) — don't leave a finding unclassified, it's how CRITICAL items get lost in a pile of LOW nitpicks.
4. For anything touching a scene file (`.tscn`), open it in the editor rather than reviewing the text diff alone — a signal-connection break won't always be obvious from the raw text.
