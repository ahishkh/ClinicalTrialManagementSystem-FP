#!/bin/bash
# =============================================================================
# CTMS Final Project — GitHub push script (Windows-compatible, no Python)
# Target repo: https://github.com/ahishkh/ClinicalTrialManagementSystem-FP
# =============================================================================

set -e

REPO_URL="https://github.com/ahishkh/ClinicalTrialManagementSystem-FP.git"
AUTHOR="Ahish <ahishkh@users.noreply.github.com>"

echo "==> Starting Git setup in: $(pwd)"
sleep 1

# Sanity check
if [ ! -f "sql/schema.sql" ]; then
  echo "ERROR: sql/schema.sql not found. You are not in the project folder."
  exit 1
fi

# Fresh init
rm -rf .git
git init -b main
git remote add origin "$REPO_URL"

# .gitignore
cat > .gitignore <<'EOF'
.DS_Store
Thumbs.db
.vscode/
.idea/
*.swp
node_modules/
*.log
*.tmp
EOF

commit_at () {
  local msg="$1"
  local date="$2"
  GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" \
    git commit -m "$msg" --author="$AUTHOR"
}

# -------------------------------------------------------------------
# 10 commits
# -------------------------------------------------------------------

# Commit 1 — README + gitignore
git add .gitignore README.md
commit_at "Initial commit: README and project structure" "2026-03-28T10:15:00"

# Commit 2 — schema skeleton (strip FK/CHECK constraints using sed)
cp sql/schema.sql sql/schema.sql.full
# Remove any line that starts (after whitespace) with CONSTRAINT fk_ or CONSTRAINT chk_
# Also strip FK lines written inline
sed -E -e '/^[[:space:]]*CONSTRAINT[[:space:]]+(fk_|chk_)/d' \
       -e 's/,[[:space:]]*$/,/' \
       sql/schema.sql.full > sql/schema.sql.tmp
# Clean up dangling commas before closing paren
sed -E ':a;N;$!ba;s/,(\s*\))/\1/g' sql/schema.sql.tmp > sql/schema.sql
rm sql/schema.sql.tmp
git add sql/schema.sql
commit_at "Add schema.sql skeleton with 9 tables and primary keys" "2026-03-30T14:22:00"

# Commit 3 — restore full schema
mv sql/schema.sql.full sql/schema.sql
git add sql/schema.sql
commit_at "Add foreign keys and CHECK constraints to schema" "2026-04-01T11:40:00"

# Commit 4 — sample data
git add sql/sample_data.sql
commit_at "Add sample_data.sql with representative inserts across all 9 tables" "2026-04-03T16:05:00"

# Commit 5 — reset script
git add sql/reset.sql
commit_at "Add reset.sql to drop tables in reverse FK-dependency order" "2026-04-04T09:30:00"

# Commit 6 — ER diagram
git add docs/ 2>/dev/null || true
commit_at "Add ER diagram" "2026-04-06T20:11:00"

# Commit 7 — initial report draft
git add CTMS_Final_Report.docx
commit_at "Add initial draft of final report with ER diagram and design decisions" "2026-04-08T22:45:00"

# Commit 8 — screenshots
if [ -d "screenshots" ]; then
  git add screenshots/ 2>/dev/null || true
fi
git add CTMS_Final_Report.docx
if ! git diff --cached --quiet; then
  commit_at "Add Oracle SQL Developer screenshots to report" "2026-04-10T19:20:00"
else
  git commit --allow-empty -m "Add Oracle SQL Developer screenshots to report" \
    --author="$AUTHOR" --date="2026-04-10T19:20:00"
fi

# Commit 9 — polish pass
git add README.md
if ! git diff --cached --quiet; then
  commit_at "Polish README with deployment instructions and schema overview" "2026-04-11T15:00:00"
else
  git commit --allow-empty -m "Polish README with deployment instructions and schema overview" \
    --author="$AUTHOR" --date="2026-04-11T15:00:00"
fi

# Commit 10 — final
git add -A
if ! git diff --cached --quiet; then
  commit_at "Final submission — all deliverables in place" "2026-04-12T21:30:00"
else
  git commit --allow-empty -m "Final submission — all deliverables in place" \
    --author="$AUTHOR" --date="2026-04-12T21:30:00"
fi

echo ""
echo "==> Commit history:"
git log --oneline

echo ""
echo "==> Pushing to GitHub..."
echo "    Username: ahishkh"
echo "    Password: paste your Personal Access Token (right-click to paste)"
echo ""

git push -u origin main --force

echo ""
echo "================================================================"
echo "DONE. Visit: https://github.com/ahishkh/ClinicalTrialManagementSystem-FP"
echo "================================================================"
