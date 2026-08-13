# Speaker notes — Git for Designers

**Two timing tracks.**
- **15-min track:** slides 1–13, 15–16, 19 (demo, short version: skip the conflict), 20, 25. Skip everything badged "30-MIN CUT", skip slides 14/17/18, do the demo without the conflict beat (~4 min).
- **30-min track:** everything, full demo with conflict, Q&A at the end.

Deck controls: ← → arrows, or click right/left half. `#n` in the URL jumps to slide n. Badged slides show "· 30-min cut" next to the counter.

---

**1 · Title** — *(15s)* "This is a field guide, not an engineering lecture. By the end you'll know eight words and one skill."

**2 · Why now (~65%)** — *(90s)* Let the number breathe. The point isn't fear: the point is that review — not typing — is where design quality now lives. "The AI types. Somebody still decides. I want that somebody to be you."

**3 · You already think in git** — *(2 min)* Walk the rows top to bottom. Pause on the last row — autosave is the one *false* friend: git only saves what you deliberately commit. This is the slide for the skeptical third who've never opened a terminal: nothing here is new to them conceptually.

**4 · Eight words** — *(30s)* "That's the entire vocabulary. Everything else engineers say about git is dialect."

**5 · repo** — *(60s)* Terminal frame is real output from the practice repo they'll get a link to. "The history IS the product spec."

**6 · clone** — *(45s)* One-time setup. Reassure: "You'll say this once per project and never think about it again."

**7 · branch** — *(60s)* THE safety message: you cannot hurt main from a branch. This unlocks fearless experimentation — same reason they branch in Figma. Mention the naming convention (`design/…`) — it makes designer work visible in the repo.

**8 · commit** — *(60s)* "Version history where you pick the moments." Small commits = reviewable commits. The AI writes the message; you make it honest.

**9 · diff** — *(2 min — slow down)* **This is the thesis slide.** Red was, green is. If the room learns one thing, it's this. "You already do pixel-perfect review in Figma; a diff is the same act on code."

**10 · PR** — *(60s)* Design review for code. Comments land on lines. Nothing merges without approval — the PR is where a designer's opinion becomes enforceable.

**11 · merge** — *(45s)* Publish to library. Say the doctrine line out loud: **"A human owns every merge."**

**12 · conflict** — *(90s)* Reframe from scary to flattering: git is refusing to *guess between two design decisions*. The markers are just "option A / option B, choose." You'll show this live in a minute.

**13 · THE MAP** — *(90s)* The conceptual bridge before real screenshots. Trace the loop left to right, then point at the sun: "Notice the three rays — say it, read the diff, own the merge. Those never get delegated."

**14 · Claude Code (screenshot)** — *(45s)* "This is my actual setup." Point at where you type. Nothing on this screen is engineering-only.

**15 · Terminal / graph** — *(60s)* Real output, not a mockup. Read two commit messages aloud, bottom-up. "This is the design history of the product, with names attached."

**16 · GitHub PR (real)** — *(60s)* A real PR from GitHub's own design-system team. Purple badge = a person decided. Note the reviewer with the green check — review is a *role*, and designers can hold it.

**17 · GitHub diff** — *(45s)* Same grammar as slide 9, different tool. And look at *what* changed: hardcoded value out, token in — "you already know this move from our own token work."

**18 · Figma (screenshot)** — *(30s)* Close the loop: the change started here. Figma branch → git branch is the same mental object twice.

**19 · LIVE DEMO** — *(5–7 min, script in demo/demo-script.md)* Beats: state → branch → change → **read the diff aloud** → commit → merge → merge #2 → **conflict** → resolve by keeping both intents → history graph. If anything breaks: keep talking, arrow forward — slides 5–12 contain every beat as frames.

**20 · Rules of the road** — *(90s)* Read all five, no commentary needed by now. #4 gets the emphasis: "'The AI did it' is never an acceptable answer for shipped work."

**21 · Undo (CUT)** — *(60s)* Kills the last fear: committed = recoverable. Revert is "restore version" with a paper trail.

**22 · .gitignore (CUT)** — *(45s)* Noise control. Point out the practice repo ships one.

**23 · Worktrees (CUT)** — *(60s)* The power move: parallel explorations in parallel folders — this is how agents run several of your ideas at once. Plant the seed, don't teach it.

**24 · Where this goes** — *(60s)* The teaser: tokens enforced at write-time, an AI reviewer on every PR, a guard that blocks commits to main. The true story: **the guard fired on this very deck while I was building it.** Invite follow-up rather than explaining the factory.

**25 · Three things this week** — *(45s)* Concrete asks, smallest possible: clone, steal, read one diff. "If you do only one — ask an engineer for one diff tomorrow and read it with them."

**26 · Q&A (CUT)** — Seeded questions on the slide if the room is quiet. Likely real questions:
- *"Do I need to learn the commands?"* No — say it. But learn to **read** status, diff, and the graph.
- *"What if I break something?"* On a branch you can't. That's the whole point of branching.
- *"Rebase?"* "A tidier way to merge. Let the AI do it; not designer-essential."
- *"Can Figma and git sync?"* Different histories today; Code Connect bridges components. The workflow bridge is you.
