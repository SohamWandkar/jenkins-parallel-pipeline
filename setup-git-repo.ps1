# PowerShell script to set up Git repository with multiple branches
# This creates a local Git repository for the Multibranch Pipeline

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Setting up Git Repository for Multibranch Pipeline" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Initialize Git repository if not already initialized
if (-not (Test-Path ".git")) {
    Write-Host "`nInitializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "`nGit repository already exists" -ForegroundColor Green
}

# Configure Git user if not set
$gitUserName = git config user.name
if ([string]::IsNullOrEmpty($gitUserName)) {
    Write-Host "`nConfiguring Git user..." -ForegroundColor Yellow
    git config user.name "DevOps Student"
    git config user.email "devops@example.com"
    Write-Host "✓ Git user configured" -ForegroundColor Green
}

# Create a sample application file
Write-Host "`nCreating sample application files..." -ForegroundColor Yellow
@"
# Sample Application for Multi-Branch Pipeline Demo

This is a demo application for testing the multi-branch pipeline with parallel builds.

## Branches:
- development: Development environment
- staging: Staging environment  
- production: Production environment
- feature-1: Feature branch 1
- feature-2: Feature branch 2
"@ | Out-File -FilePath "README-APP.md" -Encoding UTF8

@"
def main():
    print("Multi-Branch Pipeline Demo Application")
    print("This application demonstrates parallel builds across branches")
    return True

if __name__ == "__main__":
    main()
"@ | Out-File -FilePath "app.py" -Encoding UTF8

Write-Host "✓ Sample application files created" -ForegroundColor Green

# Add all files and commit to main/master
Write-Host "`nCommitting files to main branch..." -ForegroundColor Yellow
git add .
git commit -m "Initial commit: Multi-branch pipeline setup with parallel builds" 2>$null

# Rename master to main if needed
$currentBranch = git rev-parse --abbrev-ref HEAD
if ($currentBranch -eq "master") {
    git branch -m main
}

Write-Host "✓ Files committed to main branch" -ForegroundColor Green

# Create and set up development branch
Write-Host "`nCreating development branch..." -ForegroundColor Yellow
git checkout -b development 2>$null
"Development environment configuration" | Out-File -FilePath "env.dev" -Encoding UTF8
git add env.dev
git commit -m "Add development environment configuration" 2>$null
Write-Host "✓ Development branch created" -ForegroundColor Green

# Create and set up staging branch
Write-Host "`nCreating staging branch..." -ForegroundColor Yellow
git checkout -b staging 2>$null
"Staging environment configuration" | Out-File -FilePath "env.staging" -Encoding UTF8
git add env.staging
git commit -m "Add staging environment configuration" 2>$null
Write-Host "✓ Staging branch created" -ForegroundColor Green

# Create and set up production branch
Write-Host "`nCreating production branch..." -ForegroundColor Yellow
git checkout -b production 2>$null
"Production environment configuration" | Out-File -FilePath "env.prod" -Encoding UTF8
git add env.prod
git commit -m "Add production environment configuration" 2>$null
Write-Host "✓ Production branch created" -ForegroundColor Green

# Create feature branches
Write-Host "`nCreating feature-1 branch..." -ForegroundColor Yellow
git checkout main 2>$null
git checkout -b feature-1 2>$null
"Feature 1: New login system" | Out-File -FilePath "feature-1.txt" -Encoding UTF8
git add feature-1.txt
git commit -m "Add feature-1: New login system" 2>$null
Write-Host "✓ Feature-1 branch created" -ForegroundColor Green

Write-Host "`nCreating feature-2 branch..." -ForegroundColor Yellow
git checkout main 2>$null
git checkout -b feature-2 2>$null
"Feature 2: Dashboard updates" | Out-File -FilePath "feature-2.txt" -Encoding UTF8
git add feature-2.txt
git commit -m "Add feature-2: Dashboard updates" 2>$null
Write-Host "✓ Feature-2 branch created" -ForegroundColor Green

# Return to main branch
git checkout main 2>$null

# Display branch information
Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "Git Repository Setup Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "`nAvailable branches:" -ForegroundColor Yellow
git branch

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "Repository Path:" -ForegroundColor Yellow
Write-Host (Get-Location).Path -ForegroundColor White
Write-Host "=========================================" -ForegroundColor Cyan

Write-Host "`nNext Steps:" -ForegroundColor Yellow
Write-Host "1. Copy this path: $(Get-Location).Path" -ForegroundColor White
Write-Host "2. In Jenkins, create a 'Multibranch Pipeline' job" -ForegroundColor White
Write-Host "3. Add this path as the Git repository URL" -ForegroundColor White
Write-Host "4. Jenkins will automatically discover all branches!" -ForegroundColor White
Write-Host "`n=========================================" -ForegroundColor Cyan

