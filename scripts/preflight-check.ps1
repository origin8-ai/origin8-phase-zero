# Preflight Check Script for Origin8 Phase Zero Workshop (PowerShell)
# Verifies environment is ready before starting workshop

$ErrorActionPreference = "Continue"

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Origin8 Phase Zero Preflight Check" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

$script:Errors = 0
$script:Warnings = 0

function Check-Command {
    param([string]$Command)
    
    if (Get-Command $Command -ErrorAction SilentlyContinue) {
        Write-Host "✓ $Command is installed" -ForegroundColor Green
        return $true
    } else {
        Write-Host "✗ $Command is NOT installed" -ForegroundColor Red
        $script:Errors++
        return $false
    }
}

Write-Host "1. Checking required software..."
Write-Host "--------------------------------"

# Check Node.js
if (Check-Command "node") {
    $nodeVersion = node --version
    Write-Host "  Node.js version: $nodeVersion"
    
    # Extract major version
    $nodeMajor = [int]($nodeVersion -replace 'v(\d+)\..*', '$1')
    if ($nodeMajor -lt 18) {
        Write-Host "  ✗ Node.js 18+ required (you have $nodeVersion)" -ForegroundColor Red
        $script:Errors++
    } else {
        Write-Host "  ✓ Node.js version is sufficient" -ForegroundColor Green
    }
}

# Check npm
if (Check-Command "npm") {
    $npmVersion = npm --version
    Write-Host "  npm version: $npmVersion"
}

# Check Git
if (Check-Command "git") {
    $gitVersion = git --version
    Write-Host "  $gitVersion"
}

Write-Host ""
Write-Host "2. Checking Git configuration..."
Write-Host "--------------------------------"

# Check Git user config
try {
    $gitUser = git config user.name 2>$null
    if ($gitUser) {
        Write-Host "✓ Git user.name: $gitUser" -ForegroundColor Green
    } else {
        Write-Host "⚠ Git user.name not configured" -ForegroundColor Yellow
        Write-Host "  Run: git config user.name `"Your Name`""
        $script:Warnings++
    }
} catch {
    Write-Host "⚠ Could not read Git user.name" -ForegroundColor Yellow
    $script:Warnings++
}

try {
    $gitEmail = git config user.email 2>$null
    if ($gitEmail) {
        Write-Host "✓ Git user.email: $gitEmail" -ForegroundColor Green
    } else {
        Write-Host "⚠ Git user.email not configured" -ForegroundColor Yellow
        Write-Host "  Run: git config user.email `"your.email@example.com`""
        $script:Warnings++
    }
} catch {
    Write-Host "⚠ Could not read Git user.email" -ForegroundColor Yellow
    $script:Warnings++
}

Write-Host ""
Write-Host "3. Checking repository state..."
Write-Host "--------------------------------"

# Check if we're in a git repo
if (!(Test-Path .git)) {
    Write-Host "✗ Not in a git repository" -ForegroundColor Red
    Write-Host "  Please run this script from the repository root"
    $script:Errors++
    exit 1
}

# Check current branch
$currentBranch = git branch --show-current
Write-Host "✓ Current branch: $currentBranch" -ForegroundColor Green

# Check if workshop branch exists
$workshopBranchExists = (git show-ref --verify refs/heads/workshop/phase-zero 2>$null) -or `
                        (git show-ref --verify refs/remotes/origin/workshop/phase-zero 2>$null)
if ($workshopBranchExists) {
    Write-Host "✓ Workshop branch (workshop/phase-zero) exists" -ForegroundColor Green
} else {
    Write-Host "⚠ Workshop branch (workshop/phase-zero) not found" -ForegroundColor Yellow
    Write-Host "  Facilitator may not have created it yet"
    $script:Warnings++
}

# Check working directory status
$gitStatus = git status --porcelain
if ([string]::IsNullOrEmpty($gitStatus)) {
    Write-Host "✓ Working directory is clean" -ForegroundColor Green
} else {
    Write-Host "⚠ Working directory has uncommitted changes" -ForegroundColor Yellow
    Write-Host "  Run 'git status' to see details"
    $script:Warnings++
}

Write-Host ""
Write-Host "4. Checking dependencies..."
Write-Host "--------------------------------"

if (Test-Path "apps/web") {
    Push-Location apps/web
    
    if (Test-Path "package.json") {
        Write-Host "✓ package.json exists" -ForegroundColor Green
        
        # Install if node_modules missing
        if (!(Test-Path "node_modules")) {
            Write-Host "⚠ node_modules not found, installing..." -ForegroundColor Yellow
            npm install
        } else {
            Write-Host "✓ node_modules exists" -ForegroundColor Green
        }
        
        if (Test-Path "package-lock.json") {
            Write-Host "✓ package-lock.json exists" -ForegroundColor Green
        } else {
            Write-Host "⚠ package-lock.json missing" -ForegroundColor Yellow
            $script:Warnings++
        }
    } else {
        Write-Host "✗ package.json not found in apps/web" -ForegroundColor Red
        $script:Errors++
    }
    
    Pop-Location
} else {
    Write-Host "⚠ apps/web directory not found" -ForegroundColor Yellow
    $script:Warnings++
}

Write-Host ""
Write-Host "5. Running tests..."
Write-Host "--------------------------------"

if ((Test-Path "apps/web") -and (Test-Path "apps/web/package.json")) {
    Push-Location apps/web
    
    Write-Host "Running: npm test"
    npm test
    $testExitCode = $LASTEXITCODE
    
    if ($testExitCode -eq 0) {
        Write-Host "✓ Tests passed" -ForegroundColor Green
    } elseif ($testExitCode -eq 1) {
        Write-Host "⚠ Some tests failed (this may be expected)" -ForegroundColor Yellow
        Write-Host "  Check with facilitator if this is the baseline state"
        $script:Warnings++
    } else {
        Write-Host "✗ Tests failed to run" -ForegroundColor Red
        $script:Errors++
    }
    
    Pop-Location
}

Write-Host ""
Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Preflight Check Complete" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

if ($script:Errors -eq 0 -and $script:Warnings -eq 0) {
    Write-Host "✓ All checks passed!" -ForegroundColor Green
    Write-Host "You're ready to start the workshop."
    exit 0
} elseif ($script:Errors -eq 0) {
    Write-Host "⚠ $($script:Warnings) warning(s)" -ForegroundColor Yellow
    Write-Host "You can proceed, but address warnings if possible."
    exit 0
} else {
    Write-Host "✗ $($script:Errors) error(s), $($script:Warnings) warning(s)" -ForegroundColor Red
    Write-Host "Please fix errors before starting the workshop."
    Write-Host ""
    Write-Host "For help, see: docs/workshop/01-setup.md"
    exit 1
}
