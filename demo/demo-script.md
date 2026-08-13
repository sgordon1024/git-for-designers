# Live demo script — Git for Designers

**Target: 5–7 minutes.** Every beat below also exists as a styled terminal frame in the deck, so if anything misbehaves live, keep talking and advance the slides — the audience sees the same thing either way.

## Pre-flight (5 minutes before the talk)

1. Run `demo/reset.sh` — puts the repo back at the start state.
2. Open a fresh Claude Code session **in `demo/practice-repo/`** (not the workspace root).
3. Confirm the chassis guard is in warn mode: the repo ships `.claude/settings.local.json` with `C3PO_GUARD=warn`. If a commit on main gets **blocked** (⛔) instead of warned during rehearsal, quit and relaunch Claude Code from a terminal with `C3PO_GUARD=warn claude`.
4. Font size up. Terminal theme dark. Close notifications.

> The guard firing is a *feature*, not a bug: when it warns on the merge-to-main beats, point at it — "my own setup complains when anything commits to main. That paranoia is the whole talk."

## The beats — say it, don't type it

Everything in quotes is what you literally say to Claude Code. After each response, narrate what just happened in git terms.

### 1. Orientation (30s)
> "What's the state of this repo?"

Point at: `On branch main`, `working tree clean`, and the three-commit history — *"a repo is the file, the history, and the branches, all in one folder."*

### 2. Branch (30s)
> "Make me a branch for tweaking the primary color."

Point at: `Switched to a new branch 'design/token-tweak'` — *"a branch is a Figma branch. Main is untouched. I can't break anything from here."*

### 3. Change + read the diff (90s) — **the core designer skill**
> "Deepen the primary green a touch for better contrast, then show me exactly what changed."

Point at the diff: minus-line is the old value, plus-line is the new one. *"You review AI work by reading this, not by trusting the summary. If you learn one thing today, it's reading a diff."*

### 4. Commit (30s)
> "Commit that with a clear message."

*"A commit is a named save point — Figma version history, but you choose when and what to call it."*

### 5. Merge, the easy one (30s)
> "Merge it back into main."

*"Merge = publish to library. My change is now the shared truth."* (Guard may warn here — see pre-flight note.)

### 6. The conflict (2–3 min) — **the moment they remember**
Setup line to the room: *"Two of my teammates have branches open. Watch what happens when design decisions collide."*

> "Merge design/cta-copy."

Clean. Then:

> "Now merge design/brand-refresh."

**CONFLICT.** Don't rush. *"Git isn't broken — it's refusing to guess between two design decisions. One branch changed the button copy, the other changed the button style. Same line. A human has to choose. That human is you — this is the job."*

> "Show me the conflicted part of index.html."

Walk the markers: `<<<<<<< HEAD` = what main says, `=======` divider, `>>>>>>> design/brand-refresh` = what the branch says.

> "Keep the new copy AND the accent button, then finish the merge."

*"The resolution wasn't either/or — it was a design call. AI typed; I decided."*

### 7. The payoff (30s)
> "Show me the history as a graph."

The branch-and-merge graph appears. *"This is the design history of the project — every decision, who made it, in what order. Figma version history for the whole product."*

## Reset between rehearsals

```bash
demo/reset.sh
```

Rebuild from nothing (new SHAs, same story): `demo/setup.sh`.

## Optional: make the PR beat live too

The demo is fully local — PRs need GitHub, which is covered by screenshots in the deck. If you'd rather show a real PR live, before the talk: create an empty repo under your GitHub account, push `practice-repo` to it, and add a beat between 5 and 6: *"Open a pull request for this branch."* Keep the screenshot slides as backup either way.
