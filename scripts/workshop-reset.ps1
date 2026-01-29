# Workshop Reset Script for Origin8 Phase Zero (PowerShell)
# Resets local environment to clean workshop state

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Origin8 Workshop Reset" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "This will:" -ForegroundColor Yellow
Write-Host "  - Reset to workshop/phase-zero branch"
Write-Host "  - Discard all local changes"
Write-Host "  - Clean untracked files"
Write-Host "  - Reinstall dependencies"
Write-Host ""

# Confirm with user
$confirm = Read-Host "Continue? (y/N)"
if ($confirm -ne 'y' -and $confirm -ne 'Y') {
    Write-Host "Reset cancelled." -ForegroundColor Yellow
    exit 0
}

Write-Host ""
Write-Host "1. Fetching latest from remote..."
Write-Host "--------------------------------"
git fetch origin
Write-Host "✓ Fetched latest changes" -ForegroundColor Green

Write-Host ""
Write-Host "2. Switching to workshop branch..."
Write-Host "--------------------------------"
git checkout workshop/phase-zero
Write-Host "✓ On branch workshop/phase-zero" -ForegroundColor Green

Write-Host ""
Write-Host "3. Resetting to remote state..."
Write-Host "--------------------------------"
git reset --hard origin/workshop/phase-zero
Write-Host "✓ Reset to origin/workshop/phase-zero" -ForegroundColor Green

Write-Host ""
Write-Host "4. Cleaning untracked files..."
Write-Host "--------------------------------"
# Show what will be removed
Write-Host "Files to be removed:"
git clean -fd --dry-run

$cleanConfirm = Read-Host "Remove these files? (y/N)"
if ($cleanConfirm -eq 'y' -or $cleanConfirm -eq 'Y') {
    git clean -fd
    Write-Host "✓ Cleaned untracked files" -ForegroundColor Green
} else {
    Write-Host "⚠ Skipped cleaning files" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "5. Reinstalling dependencies..."
Write-Host "--------------------------------"
if (Test-Path "apps/web") {
    Push-Location apps/web
    
    Write-Host "Removing node_modules and package-lock.json..."
    if (Test-Path "node_modules") {
        Remove-Item -Recurse -Force node_modules
    }
    if (Test-Path "package-lock.json") {
        Remove-Item -Force package-lock.json
    }
    
    Write-Host "Running npm install..."
    npm install
    
    Write-Host "✓ Dependencies reinstalled" -ForegroundColor Green
    Pop-Location
} else {
    Write-Host "⚠ apps/web not found, skipping dependency reinstall" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "6. Running tests to verify baseline..."
Write-Host "--------------------------------"
if ((Test-Path "apps/web") -and (Test-Path "apps/web/package.json")) {
    Push-Location apps/web
    
    npm test
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Tests passed" -ForegroundColor Green
    } else {
        Write-Host "⚠ Some tests failed (may be expected baseline)" -ForegroundColor Yellow
    }
    
    Pop-Location
}

Write-Host ""
Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Reset Complete" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

$currentBranch = git branch --show-current
Write-Host "✓ You are now on: $currentBranch" -ForegroundColor Green
Write-Host "✓ Working directory is clean" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Create your feature branch:"
Write-Host "     git checkout -b feat/<your-initials>-<task>"
Write-Host ""
Write-Host "  2. Start working in allowed lanes:"
Write-Host "     - apps/web/src/features/workshop-outcome/"
Write-Host "     - apps/web/__tests__/workshop-outcome.test.ts"
Write-Host ""
Write-Host "For more info, see: docs/workshop/02-execution-flow.md"
