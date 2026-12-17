# Sensible Engineering

**Simple and sensible. Stay the engineer.**

AI writes code faster than we can think. So we stop reading and say "just do it",
and we end up owning code we don't understand.

Sensible keeps the speed where mistakes are cheap and brings you back in where they aren't.
It's one page of plain text that works with any coding agent.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/Parthkomalwad/sensible-engineering/main/install.sh | sh
```

It adds `SENSIBLE.md` and `DECISIONS.md`, and one line to the instruction file each agent already reads
(Claude Code, Codex, Cursor, Gemini, Copilot). It changes nothing else.
Remove it any time with `sh install.sh --remove`.

## What changes

- **It picks a gear.** Easy-to-undo work goes fast. Data, auth, APIs and new dependencies slow down.
- **It talks less.** Short replies, the important bit first, questions only at a real fork.
- **You keep building.** On the hard parts it asks how you'd do it, and offers to leave the core for you to write.
- **It builds simple first.** Work, then right, then fast. Nothing you didn't ask for.
- **It remembers why.** Big decisions go in `DECISIONS.md`, with the "why" in your words. Later it asks if they still hold.

## Want a guarantee?

A text file is advice. `check.sh` isn't. Run it in CI and it fails when risky files change
with no line in `DECISIONS.md`.

```sh
curl -fsSL https://raw.githubusercontent.com/Parthkomalwad/sensible-engineering/main/check.sh -o check.sh
sh check.sh origin/main
```

Change what counts as risky with `SENSIBLE_RISKY` (a regex of file paths).

## Works with

It doesn't replace good skills like Karpathy's guidelines, Matt Pocock's grill-me or gstack.
Those make the code and the plan better. Sensible keeps *you* sharp. Use them together.

## Why I built this

<!-- Parth: this part is yours to write. -->

Read the first post: [Sensible Engineering #1: I stopped reading what my AI writes](https://parthkomalwad.substack.com)

## License

MIT
