# SHOT-LIST — two screenshots only you can take (~5 minutes)

Already captured for you (in `deck/shots/`): the GitHub PR pages (`github-pr-merged.png`, `github-pr-diff.png`) — a real merged PR from GitHub's own design system (primer/css #1756), captured in dark mode. The terminal frames in the deck are real output from the practice repo, rendered as live text.

Two slots remain — swap each placeholder by dropping a file into `deck/shots/` with the exact filename, then the deck picks it up (see "wiring in" below).

## Shot A — `claude-code.png` (deck slide 14: "Claude Code — where you say it")

1. Run `demo/reset.sh`, open Claude Code in `demo/practice-repo/`.
2. Say: *"Make me a branch for tweaking the primary color."* Let it respond.
3. Capture just the window: **⌘⇧4, then Space, click the Claude Code window.**
   Target ~2560px wide; your message and the response both visible.
4. Save as `deck/shots/claude-code.png`.

## Shot B — `figma-branch.png` (deck slide 18: "Figma — where the change started")

1. Open any Figma file with a branch (the Sprout practice file from `config-takeaways/figma-practice/working/` is perfect — or any real project branch you can show internally).
2. Make sure the **branch name is visible in the toolbar** (that's the whole point of the shot).
3. ⌘⇧4 + Space window capture, ~2560px wide.
4. Save as `deck/shots/figma-branch.png`.

## Wiring in

In `deck/index.html`, find the two `[ SCREENSHOT SLOT ]` blocks (slides 14 and 18) and replace each `<div class="slot">…</div>` with:

```html
<div class="shot-wrap">
  <img class="shot" src="shots/claude-code.png" alt="Claude Code with the practice repo open">
</div>
```

(same pattern with `shots/figma-branch.png` for slide 18). If you want neon callouts on them like the GitHub slides, copy a `<div class="callout">` line from slide 16 and adjust `top`/`left` percentages.

## Re-publishing after you add them

Ask Claude Code: *"re-publish the git talk to the claude.ai/design project"* — or just present from the local file; everything works offline.
