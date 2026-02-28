#!/usr/bin/env bash
# Setup GitHub Issues labels for a new project.
# Prerequisites: gh CLI authenticated with `project` scope.
#   gh auth refresh -h github.com -s project
#
# Usage: bash setup-github.sh <owner/repo>

set -euo pipefail

REPO="${1:?Usage: bash setup-github.sh <owner/repo>}"

echo "=== Creating labels for $REPO ==="

# Status labels
gh label create "status: backlog"      --color "FBCA04" --description "Not yet committed" --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "status: todo"         --color "0E8A16" --description "Ready to pick up"   --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "status: in-progress"  --color "1D76DB" --description "Actively working"   --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "status: done"         --color "5319E7" --description "Completed"           --repo "$REPO" 2>/dev/null || echo "  (exists)"

# Area labels
gh label create "area: backend"   --color "D4C5F9" --description "Backend changes"   --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "area: frontend"  --color "BFD4F2" --description "Frontend changes"  --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "area: testing"   --color "C2E0C6" --description "Tests"             --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "area: docs"      --color "FEF2C0" --description "Documentation"     --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "area: security"  --color "E99695" --description "Security"          --repo "$REPO" 2>/dev/null || echo "  (exists)"
gh label create "area: infra"     --color "F9D0C4" --description "Infrastructure"    --repo "$REPO" 2>/dev/null || echo "  (exists)"

echo ""
echo "=== Done ==="
echo ""
echo "Next steps:"
echo "  1. Create a GitHub Project Board at https://github.com/${REPO}/projects"
echo "  2. Add columns: Backlog, Todo, In Progress, Done"
echo "  3. Create issues from BACKLOG.md:"
echo "     gh issue create --title 'Task' --body 'Details' --label 'status: todo,area: backend' --repo $REPO"
