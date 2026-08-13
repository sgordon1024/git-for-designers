#!/bin/bash
# Builds demo/practice-repo from scratch: a tiny signup-card page with a real
# git history, plus two seeded design/* branches that conflict on the same line.
# Safe to re-run: it deletes and recreates practice-repo.
set -euo pipefail

cd "$(dirname "$0")"
rm -rf practice-repo
mkdir practice-repo
cd practice-repo

git init -b main -q
git config user.name "Steve Gordon"
git config user.email "steve.gordon@willowtreeapps.com"

# ── Commit 1: the component, with hardcoded values (how it usually starts) ──
mkdir -p styles
cat > index.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sprout — Sign up</title>
  <link rel="stylesheet" href="styles/tokens.css">
  <link rel="stylesheet" href="styles/card.css">
</head>
<body>
  <main class="page">
    <section class="card">
      <h1 class="card-title">Grow with Sprout</h1>
      <p class="card-body">Track every plant you own, and keep them all alive this time.</p>
      <button class="btn btn-primary">Sign up</button>
      <p class="card-fineprint">Free for your first 10 plants.</p>
    </section>
  </main>
</body>
</html>
EOF

cat > styles/card.css <<'EOF'
.page {
  min-height: 100vh;
  display: grid;
  place-items: center;
  background: #f4f1ea;
  font-family: -apple-system, "Segoe UI", sans-serif;
}
.card {
  width: 340px;
  padding: 32px;
  background: #ffffff;
  border-radius: 8px;
  box-shadow: 0 8px 24px rgba(30, 42, 32, 0.12);
}
.card-title {
  margin: 0 0 8px;
  font-size: 24px;
  color: #1e2a20;
}
.card-body {
  margin: 0 0 24px;
  font-size: 15px;
  line-height: 1.5;
  color: #55604f;
}
.btn {
  width: 100%;
  padding: 12px 16px;
  font-size: 15px;
  font-weight: 600;
  border: none;
  border-radius: 8px;
  cursor: pointer;
}
.btn-primary {
  background: #2e7d4f;
  color: #ffffff;
}
.card-fineprint {
  margin: 12px 0 0;
  font-size: 12px;
  color: #8a927f;
  text-align: center;
}
EOF

# tokens.css exists from the start but is empty until commit 2
touch styles/tokens.css

cat > .gitignore <<'EOF'
# local editor + agent config stays out of history
.claude/
.DS_Store
EOF

git add -A
git commit -q -m "Add signup card component"

# ── Commit 2: extract the hardcoded values into design tokens ──
cat > styles/tokens.css <<'EOF'
:root {
  /* color */
  --color-bg: #f4f1ea;
  --color-surface: #ffffff;
  --color-ink: #1e2a20;
  --color-ink-muted: #55604f;
  --color-ink-faint: #8a927f;
  --color-primary: #2e7d4f;
  --color-on-primary: #ffffff;

  /* shape */
  --radius-card: 8px;
  --radius-control: 8px;

  /* space */
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-6: 24px;
  --space-8: 32px;
}
EOF

cat > styles/card.css <<'EOF'
.page {
  min-height: 100vh;
  display: grid;
  place-items: center;
  background: var(--color-bg);
  font-family: -apple-system, "Segoe UI", sans-serif;
}
.card {
  width: 340px;
  padding: var(--space-8);
  background: var(--color-surface);
  border-radius: var(--radius-card);
  box-shadow: 0 8px 24px rgba(30, 42, 32, 0.12);
}
.card-title {
  margin: 0 0 var(--space-2);
  font-size: 24px;
  color: var(--color-ink);
}
.card-body {
  margin: 0 0 var(--space-6);
  font-size: 15px;
  line-height: 1.5;
  color: var(--color-ink-muted);
}
.btn {
  width: 100%;
  padding: var(--space-3) var(--space-4);
  font-size: 15px;
  font-weight: 600;
  border: none;
  border-radius: var(--radius-control);
  cursor: pointer;
}
.btn-primary {
  background: var(--color-primary);
  color: var(--color-on-primary);
}
.card-fineprint {
  margin: var(--space-3) 0 0;
  font-size: 12px;
  color: var(--color-ink-faint);
  text-align: center;
}
EOF

git add -A
git commit -q -m "Extract hardcoded values into design tokens"

# ── Commit 3: a small, reviewable design change ──
python3 - <<'EOF'
import pathlib
p = pathlib.Path("styles/tokens.css")
p.write_text(p.read_text().replace("--radius-card: 8px;", "--radius-card: 16px;"))
EOF
git add -A
git commit -q -m "Round card corners to 16px per design crit"

git tag demo-start

# ── Seeded branch 1: copy change on the CTA line ──
git checkout -q -b design/cta-copy
python3 - <<'EOF'
import pathlib
p = pathlib.Path("index.html")
p.write_text(p.read_text().replace(
  '<button class="btn btn-primary">Sign up</button>',
  '<button class="btn btn-primary">Start free trial</button>'))
EOF
git add -A
git commit -q -m "Change CTA copy to 'Start free trial'"

# ── Seeded branch 2: brand change on the SAME line (+ new token) ──
git checkout -q main
git checkout -q -b design/brand-refresh
python3 - <<'EOF'
import pathlib
p = pathlib.Path("index.html")
p.write_text(p.read_text().replace(
  '<button class="btn btn-primary">Sign up</button>',
  '<button class="btn btn-accent">Sign up</button>'))
t = pathlib.Path("styles/tokens.css")
t.write_text(t.read_text().replace(
  "  --space-8: 32px;\n}",
  "  --space-8: 32px;\n\n  /* accent (brand refresh) */\n  --color-accent: #b4532a;\n  --color-on-accent: #ffffff;\n}"))
c = pathlib.Path("styles/card.css")
c.write_text(c.read_text().replace(
""".btn-primary {
  background: var(--color-primary);
  color: var(--color-on-primary);
}""",
""".btn-primary {
  background: var(--color-primary);
  color: var(--color-on-primary);
}
.btn-accent {
  background: var(--color-accent);
  color: var(--color-on-accent);
}"""))
EOF
git add -A
git commit -q -m "Swap CTA to accent token for brand refresh"

git checkout -q main

# Chassis state-guard normally BLOCKS commits on main. For this teaching
# sandbox we downgrade it to warn-mode so the guard stays visible during the
# demo (a talking point!) without stopping the merge/conflict beats.
# (.claude/ is gitignored, so this never shows up in git status.)
mkdir -p .claude
cat > .claude/settings.local.json <<'EOF'
{
  "env": {
    "C3PO_GUARD": "warn"
  }
}
EOF

echo "practice-repo ready: main @ demo-start, branches design/cta-copy + design/brand-refresh"
git log --oneline
git branch
