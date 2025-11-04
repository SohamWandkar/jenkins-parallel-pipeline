# Multi-Branch Pipeline with Parallel Builds - Complete Solution

## Overview
This solution implements a **true Multibranch Pipeline** where:
- Jenkins automatically discovers multiple Git branches (development, staging, production, feature-1, feature-2)
- Each branch runs **parallel build stages** concurrently (Compile, Tests, Quality Analysis, Security Scan)
- Multiple branches can build **simultaneously** demonstrating full concurrency

## Architecture

### Multi-Branch Pipeline (Automatic Branch Discovery)
```
Git Repository
├── main (base branch)
├── development (auto-discovered by Jenkins)
├── staging (auto-discovered by Jenkins)
├── production (auto-discovered by Jenkins)
├── feature-1 (auto-discovered by Jenkins)
└── feature-2 (auto-discovered by Jenkins)
```

### Parallel Stages (Within Each Branch Build)
```
Each Branch Build Executes:
├── Parallel Stage 1: Compile & Build
├── Parallel Stage 2: Unit Tests
├── Parallel Stage 3: Integration Tests
├── Parallel Stage 4: Code Quality Analysis
└── Parallel Stage 5: Security Scan
(All 5 stages run simultaneously)
```

### Concurrent Builds (Multiple Branches Building at Once)
```
Jenkins can build multiple branches simultaneously:
- development branch → Running parallel stages
- staging branch → Running parallel stages
- production branch → Running parallel stages
- feature-1 branch → Running parallel stages
(All building at the same time)
```

## Setup Instructions

### Step 1: Set Up Git Repository with Multiple Branches

Open PowerShell in your project directory and run:

```powershell
# Navigate to your project directory
cd C:\Users\Soham\devops6

# Run the setup script
.\setup-git-repo.ps1
```

This script will:
- ✓ Initialize Git repository
- ✓ Create 5 branches (development, staging, production, feature-1, feature-2)
- ✓ Add sample files to each branch
- ✓ Commit all changes
- ✓ Display the repository path (you'll need this for Jenkins)

**Important:** Copy the repository path displayed at the end!

### Step 2: Configure Jenkins for Concurrent Builds

Before creating the pipeline, enable concurrent builds:

1. Open Jenkins: `http://localhost:8080`
2. Go to **"Manage Jenkins"** → **"System"** (or "Configure System")
3. Set **"# of executors"** to **at least 5** (to allow multiple branches + stages to run in parallel)
4. Click **"Save"**

### Step 3: Create Multibranch Pipeline in Jenkins

1. Click **"New Item"** in Jenkins Dashboard
2. Enter name: `Multi-Branch-Parallel-Pipeline`
3. Select **"Multibranch Pipeline"** (NOT "Pipeline")
4. Click **"OK"**

### Step 4: Configure Branch Sources

In the Multibranch Pipeline configuration:

1. **Branch Sources** section:
   - Click **"Add source"** → Select **"Git"**
   - **Project Repository:** Paste your repository path (from Step 1)
     - Example: `C:\Users\Soham\devops6`
     - Or use file URL: `file:///C:/Users/Soham/devops6`
   
2. **Build Configuration** section:
   - **Mode:** `by Jenkinsfile`
   - **Script Path:** `Jenkinsfile` (default)

3. **Scan Multibranch Pipeline Triggers** section:
   - Check **"Periodically if not otherwise run"**
   - Interval: `1 minute` (for demo purposes)

4. Click **"Save"**

### Step 5: Jenkins Will Automatically Scan and Discover Branches

Jenkins will immediately:
- Scan your Git repository
- Discover all branches (development, staging, production, feature-1, feature-2)
- Create a sub-job for each branch
- Display them in the pipeline view

### Step 6: Trigger Concurrent Builds

To demonstrate concurrent builds across multiple branches:

**Option A: Build All Branches Simultaneously**
1. In your Multibranch Pipeline job view, you'll see all discovered branches
2. Quickly click **"Build Now"** on multiple branch sub-jobs
3. Watch them run concurrently!

**Option B: Automated Trigger (Scan Now)**
1. Click **"Scan Multibranch Pipeline Now"**
2. Jenkins will build all branches that have changes

### Step 7: View Parallel Execution

For each branch build:
1. Click on a branch (e.g., "development")
2. Click on the latest build number
3. View the **Stage View** - you'll see 5 stages running in parallel:
   - Compile & Build
   - Unit Tests
   - Integration Tests
   - Code Quality Analysis
   - Security Scan

### Step 8: View Concurrent Execution

To see multiple branches building simultaneously:
1. Go back to the main Multibranch Pipeline view
2. Look at the **Build History** or **Branch Status**
3. You'll see multiple branches building at the same time

## Screenshot Locations for Exam Submission

### Screenshot 1: Multibranch Pipeline Overview
- Location: Main job page showing all discovered branches
- Shows: All branches (development, staging, production, feature-1, feature-2)

### Screenshot 2: Parallel Stages View
- Location: Any branch build → Stage View
- Shows: 5 parallel stages running simultaneously within one branch

### Screenshot 3: Console Output with Logger
- Location: Any branch build → Console Output
- Shows: Detailed logs with branch names in each log line

### Screenshot 4: Concurrent Branch Builds
- Location: Main job page or Build History
- Shows: Multiple branches building at the same time

### Screenshot 5: Build Timeline
- Location: Jenkins Dashboard or job page
- Shows: Timeline of concurrent executions

## Key Features Demonstrated

✅ **Multibranch Pipeline**: Automatic branch discovery from Git repository  
✅ **Parallel Builds**: 5 stages run in parallel within each branch  
✅ **Concurrent Builds**: Multiple branches can build simultaneously  
✅ **Logger Output**: Each stage shows branch name and detailed progress  
✅ **Branching Concurrency**: Full demonstration of concurrent operations  

## Testing the Setup

### Test 1: Verify Branch Discovery
```powershell
# In your project directory
git branch
# Should show: development, staging, production, feature-1, feature-2
```

### Test 2: Trigger Scan in Jenkins
- Click "Scan Multibranch Pipeline Now"
- Check that all 5+ branches are discovered

### Test 3: Build Single Branch
- Click on "development" branch
- Click "Build Now"
- Verify 5 parallel stages execute

### Test 4: Build Multiple Branches Concurrently
- Quickly trigger builds on development, staging, and production
- View Jenkins executors showing multiple running builds

## Troubleshooting

### Issue: Branches not discovered
**Solution:**
```powershell
# Verify branches exist
git branch

# Ensure Jenkinsfile exists in all branches
git checkout development
ls Jenkinsfile
```

### Issue: "Cannot find Jenkinsfile"
**Solution:** The Jenkinsfile must exist in each branch. Re-run the setup script.

### Issue: Parallel stages not running concurrently
**Solution:** Increase Jenkins executors (Manage Jenkins → System → # of executors: 5+)

### Issue: Multiple branches not building simultaneously
**Solution:** 
1. Enable concurrent builds per branch
2. In each branch job configuration → Check "Execute concurrent builds if necessary"

### Issue: Git repository path not recognized
**Solution:** Use file URL format:
- Windows: `file:///C:/Users/Soham/devops6`
- Ensure no spaces in path or use quotes

## Advanced: Enable Concurrent Builds Per Branch

To allow each branch to build multiple times simultaneously:

1. Go to each branch sub-job (e.g., development)
2. Click **"Configure"**
3. Check **"Execute concurrent builds if necessary"**
4. Click **"Save"**

## Exam Submission Checklist

- [ ] Git repository created with multiple branches
- [ ] Multibranch Pipeline job created in Jenkins
- [ ] Jenkins successfully discovered all branches
- [ ] Each branch has Jenkinsfile with parallel stages
- [ ] Single branch build shows 5 parallel stages
- [ ] Multiple branches build concurrently
- [ ] Screenshots captured:
  - [ ] Multibranch pipeline overview (all branches)
  - [ ] Stage view showing parallel stages
  - [ ] Console output with detailed logs
  - [ ] Build history showing concurrent builds
  - [ ] Jenkins dashboard with running builds
- [ ] README documentation included

## What Makes This Solution Complete

1. **Multi-branch Pipeline** ✓
   - Actual Git repository with real branches
   - Jenkins automatically discovers branches
   - Separate build configuration per branch

2. **Parallel Builds** ✓
   - 5 stages run in parallel within each build
   - Clear stage view visualization
   - Independent execution logs

3. **Concurrent Builds** ✓
   - Multiple branches can build simultaneously
   - Demonstrates true branching concurrency
   - Multiple executors utilized

4. **Logger Output** ✓
   - Each stage logs with branch name
   - Detailed progress tracking
   - Timestamp and build information

## Repository Structure
```
devops6/
├── Jenkinsfile                 # Pipeline configuration with parallel stages
├── README.md                   # This file - complete documentation
├── setup-git-repo.ps1         # PowerShell script to setup Git repository
├── README-APP.md              # Sample application readme
├── app.py                     # Sample application file
└── .git/                      # Git repository
    ├── development branch
    ├── staging branch
    ├── production branch
    ├── feature-1 branch
    └── feature-2 branch
```

## Summary

This solution provides a **complete Multi-Branch Pipeline with Parallel Builds** that demonstrates:
- Automatic branch discovery (multi-branch pipeline)
- Parallel stage execution (5 concurrent stages per build)
- Concurrent branch builds (multiple branches building simultaneously)
- Comprehensive logging (branch-specific logger output)

Perfect for your DevOps exam Task 5! 🎓

## Author
Created for DevOps Exam - Task 5: Multi-Branch Pipeline with Parallel Builds (40%)
