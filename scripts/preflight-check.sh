#!/bin/bash
# Preflight Check Script for Origin8 Phase Zero Workshop
# Verifies environment is ready before starting workshop

set -e  # Exit on error

echo "=================================="
echo "Origin8 Phase Zero Preflight Check"
echo "=================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

ERRORS=0
WARNINGS=0

# Function to check command existence
check_command() {
    if command -v $1 &> /dev/null; then
        echo -e "${GREEN}✓${NC} $1 is installed"
        return 0
    else
        echo -e "${RED}✗${NC} $1 is NOT installed"
        ERRORS=$((ERRORS + 1))
        return 1
    fi
}

# Function to check version
check_version() {
    local cmd=$1
    local version_cmd=$2
    local min_version=$3
    
    if command -v $cmd &> /dev/null; then
        local current_version=$($version_cmd)
        echo -e "${GREEN}✓${NC} $cmd version: $current_version"
        # Note: Basic version check - real comparison would need more logic
    else
        echo -e "${RED}✗${NC} $cmd not found"
        ERRORS=$((ERRORS + 1))
    fi
}

echo "1. Checking required software..."
echo "--------------------------------"

# Check Node.js
if check_command node; then
    NODE_VERSION=$(node --version)
    echo "  Node.js version: $NODE_VERSION"
    # Extract major version number
    NODE_MAJOR=$(echo $NODE_VERSION | cut -d. -f1 | sed 's/v//')
    if [ $NODE_MAJOR -lt 18 ]; then
        echo -e "  ${RED}✗${NC} Node.js 18+ required (you have $NODE_VERSION)"
        ERRORS=$((ERRORS + 1))
    else
        echo -e "  ${GREEN}✓${NC} Node.js version is sufficient"
    fi
fi

# Check npm
check_command npm
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    echo "  npm version: $NPM_VERSION"
fi

# Check Git
check_command git
if command -v git &> /dev/null; then
    GIT_VERSION=$(git --version)
    echo "  $GIT_VERSION"
fi

echo ""
echo "2. Checking Git configuration..."
echo "--------------------------------"

# Check Git user config
GIT_USER=$(git config user.name || echo "")
GIT_EMAIL=$(git config user.email || echo "")

if [ -z "$GIT_USER" ]; then
    echo -e "${YELLOW}⚠${NC} Git user.name not configured"
    echo "  Run: git config user.name \"Your Name\""
    WARNINGS=$((WARNINGS + 1))
else
    echo -e "${GREEN}✓${NC} Git user.name: $GIT_USER"
fi

if [ -z "$GIT_EMAIL" ]; then
    echo -e "${YELLOW}⚠${NC} Git user.email not configured"
    echo "  Run: git config user.email \"your.email@example.com\""
    WARNINGS=$((WARNINGS + 1))
else
    echo -e "${GREEN}✓${NC} Git user.email: $GIT_EMAIL"
fi

echo ""
echo "3. Checking repository state..."
echo "--------------------------------"

# Check if we're in a git repo
if [ ! -d .git ]; then
    echo -e "${RED}✗${NC} Not in a git repository"
    echo "  Please run this script from the repository root"
    ERRORS=$((ERRORS + 1))
    exit 1
fi

# Check current branch
CURRENT_BRANCH=$(git branch --show-current)
echo -e "${GREEN}✓${NC} Current branch: $CURRENT_BRANCH"

# Check if workshop branch exists
if git show-ref --verify --quiet refs/heads/workshop/phase-zero || \
   git show-ref --verify --quiet refs/remotes/origin/workshop/phase-zero; then
    echo -e "${GREEN}✓${NC} Workshop branch (workshop/phase-zero) exists"
else
    echo -e "${YELLOW}⚠${NC} Workshop branch (workshop/phase-zero) not found"
    echo "  Facilitator may not have created it yet"
    WARNINGS=$((WARNINGS + 1))
fi

# Check working directory status
if [ -z "$(git status --porcelain)" ]; then
    echo -e "${GREEN}✓${NC} Working directory is clean"
else
    echo -e "${YELLOW}⚠${NC} Working directory has uncommitted changes"
    echo "  Run 'git status' to see details"
    WARNINGS=$((WARNINGS + 1))
fi

echo ""
echo "4. Checking dependencies..."
echo "--------------------------------"

if [ -d "apps/web" ]; then
    cd apps/web
    
    if [ -f "package.json" ]; then
        echo -e "${GREEN}✓${NC} package.json exists"
        
        # Install if node_modules missing
        if [ ! -d "node_modules" ]; then
            echo -e "${YELLOW}⚠${NC} node_modules not found, installing..."
            npm install
        else
            echo -e "${GREEN}✓${NC} node_modules exists"
        fi
        
        if [ -f "package-lock.json" ]; then
            echo -e "${GREEN}✓${NC} package-lock.json exists"
        else
            echo -e "${YELLOW}⚠${NC} package-lock.json missing"
            WARNINGS=$((WARNINGS + 1))
        fi
    else
        echo -e "${RED}✗${NC} package.json not found in apps/web"
        ERRORS=$((ERRORS + 1))
    fi
    
    cd ../..
else
    echo -e "${YELLOW}⚠${NC} apps/web directory not found"
    WARNINGS=$((WARNINGS + 1))
fi

echo ""
echo "5. Running tests..."
echo "--------------------------------"

if [ -d "apps/web" ] && [ -f "apps/web/package.json" ]; then
    cd apps/web
    
    echo "Running: npm test"
    if npm test; then
        echo -e "${GREEN}✓${NC} Tests passed"
    else
        EXIT_CODE=$?
        if [ $EXIT_CODE -eq 1 ]; then
            echo -e "${YELLOW}⚠${NC} Some tests failed (this may be expected)"
            echo "  Check with facilitator if this is the baseline state"
            WARNINGS=$((WARNINGS + 1))
        else
            echo -e "${RED}✗${NC} Tests failed to run"
            ERRORS=$((ERRORS + 1))
        fi
    fi
    
    cd ../..
fi

echo ""
echo "=================================="
echo "Preflight Check Complete"
echo "=================================="
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed!${NC}"
    echo "You're ready to start the workshop."
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ $WARNINGS warning(s)${NC}"
    echo "You can proceed, but address warnings if possible."
    exit 0
else
    echo -e "${RED}✗ $ERRORS error(s), $WARNINGS warning(s)${NC}"
    echo "Please fix errors before starting the workshop."
    echo ""
    echo "For help, see: docs/workshop/01-setup.md"
    exit 1
fi
