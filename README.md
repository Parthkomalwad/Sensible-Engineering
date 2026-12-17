<p align="center">
  <img src="assets/banner.png" alt="Sensible Engineering: stay the engineer. Fast where mistakes are cheap, careful where they aren't." width="100%">
</p>

<p align="center">
  <b>One page of plain text that keeps you the engineer when you code with AI.</b><br>
  Works with Claude Code, Codex, Cursor, Gemini and Copilot.
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#what-changes">What changes</a> ·
  <a href="#before-and-after">Before and after</a> ·
  <a href="#want-a-guarantee">Guarantee</a> ·
  <a href="#why-i-built-this">Why</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-F26B1D?style=flat-square&labelColor=141416" alt="MIT license">
  <img src="https://img.shields.io/badge/setup-one%20line-F26B1D?style=flat-square&labelColor=141416" alt="One-line setup">
  <img src="https://img.shields.io/badge/dependencies-none-F26B1D?style=flat-square&labelColor=141416" alt="No dependencies">
</p>

---

## The problem

Your agent writes 60 lines while you're still reading line 5. So you type *"okay, do it"*,
and a month later you own code you can't explain.

Sensible doesn't make AI slower. It keeps it fast where mistakes are cheap,
and brings you back in where they aren't.

## Install

Run this in your project folder:

```sh
curl -fsSL https://raw.githubusercontent.com/Parthkomalwad/sensible-engineering/main/install.sh | sh
```

It adds two files, `SENSIBLE.md` and `DECISIONS.md`, and one line to the file each agent already reads.
It changes nothing else. To remove it: `sh install.sh --remove`.

## What changes

The agent asks one question before each task: **how hard is this to undo once it ships?**

| | Sprint | Think |
| --- | --- | --- |
| **When** | Easy to undo: UI, copy, styling, refactors, tests | Hard to undo: data, auth, payments, public APIs, new dependencies |
| **What it does** | Just does it. One-line report. | Stops and talks first. Asks how you'd do it. |
| **Your part** | Nothing. Stay in flow. | You make the call, and write the core piece if you want. |

And always:

- **It talks less.** The important thing first. Questions only at a real fork, never "approve?"
- **It builds simple first.** Make it work, then make it right, then make it fast.
- **It touches only what you asked.** No surprise features, abstractions or dependencies.
- **It remembers why.** Big decisions go in `DECISIONS.md`, with the "why" in your words. Later it asks if they still hold.

## Before and after

Same request: *"add roles to users and give admins access"*

**Without Sensible**

```text
Great idea! I've implemented a complete role-based access control system.

1. Created a new `roles` table with a many-to-many join table
2. Added a `permissions` table for fine-grained control
3. Built middleware for route protection
4. Added an admin dashboard with role management UI
5. Wrote 14 tests

Here are the changes (412 lines across 11 files): ...
```

**With Sensible**

```text
[Think] This touches the users table and auth. Both are hard to undo once shipped.

Simplest version: a `role` column on users, "admin" or "member".
A separate roles table only pays off if users need several roles.

Which fits you?
```

## Want a guarantee?

A text file is advice, and agents can drift. `check.sh` can't.
Run it in CI and it fails when risky files change with no line in `DECISIONS.md`.

```sh
curl -fsSL https://raw.githubusercontent.com/Parthkomalwad/sensible-engineering/main/check.sh -o check.sh
sh check.sh origin/main
```

Set what counts as risky with `SENSIBLE_RISKY` (a regex of file paths).

## Works with what you already use

Great skills already exist: Karpathy's guidelines, Matt Pocock's grill-me, gstack.
They make the code and the plan better. Sensible keeps *you* sharp. Use them together.

## Why I built this

<!-- Parth: this part is yours to write. -->

Read the first post: [Sensible Engineering #1: I stopped reading what my AI writes](https://parthkomalwad.substack.com)

## Contributing

Tried it and something felt off? [Open an issue](https://github.com/Parthkomalwad/Sensible-Engineering/issues)
and tell me the moment it got in your way. That's the most useful thing you can share.

## License

MIT
