#!/bin/bash
# Workshop Reset Script for Origin8 Phase Zero
# Resets local environment to clean workshop state

set -e  # Exit on error

echo "=================================="
echo "Origin8 Workshop Reset"
echo "=================================="
echo ""
echo "This will:"
echo "  - Reset to workshop/phase-zero branch"
echo "  - Discard all local changes"
echo "  - Clean untracked files"
echo "  - Reinstall dependencies"
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Confirm with user
read -p "Continue? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Reset cancelled."
    exit 0
fi

echo ""
echo "1. Fetching latest from remote..."
echo "--------------------------------"
git fetch origin
echo -e "${GREEN}✓${NC} Fetched latest changes"

echo ""
echo "2. Switching to workshop branch..."
echo "--------------------------------"
git checkout workshop/phase-zero
echo -e "${GREEN}✓${NC} On branch workshop/phase-zero"

echo ""
echo "3. Resetting to remote state..."
echo "--------------------------------"
git reset --hard origin/workshop/phase-zero
echo -e "${GREEN}✓${NC} Reset to origin/workshop/phase-zero"

echo ""
echo "4. Cleaning untracked files..."
echo "--------------------------------"
# Show what will be removed
echo "Files to be removed:"
git clean -fd --dry-run

read -p "Remove these files? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git clean -fd
    echo -e "${GREEN}✓${NC} Cleaned untracked files"
else
    echo -e "${YELLOW}⚠${NC} Skipped cleaning files"
fi

echo ""
echo "5. Reinstalling dependencies..."
echo "--------------------------------"
if [ -d "apps/web" ]; then
    cd apps/web
    
    echo "Removing node_modules and package-lock.json..."
    rm -rf node_modules package-lock.json
    
    echo "Running npm install..."
    npm install
    
    echo -e "${GREEN}✓${NC} Dependencies reinstalled"
    cd ../..
else
    echo -e "${YELLOW}⚠${NC} apps/web not found, skipping dependency reinstall"
fi

echo ""
echo "6. Running tests to verify baseline..."
echo "--------------------------------"
if [ -d "apps/web" ] && [ -f "apps/web/package.json" ]; then
    cd apps/web
    
    if npm test; then
        echo -e "${GREEN}✓${NC} Tests passed"
    else
        echo -e "${YELLOW}⚠${NC} Some tests failed (may be expected baseline)"
    fi
    
    cd ../..
fi

echo ""
echo "=================================="
echo "Reset Complete"
echo "=================================="
echo ""
echo -e "${GREEN}✓${NC} You are now on: $(git branch --show-current)"
echo -e "${GREEN}✓${NC} Working directory is clean"
echo ""
echo "Next steps:"
echo "  1. Create your feature branch:"
echo "     git checkout -b feat/<your-initials>-<task>"
echo ""
echo "  2. Start working in allowed lanes:"
echo "     - apps/web/src/features/workshop-outcome/"
echo "     - apps/web/__tests__/workshop-outcome.test.ts"
echo ""
echo "For more info, see: docs/workshop/02-execution-flow.md"
