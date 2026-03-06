# 📤 GitHub Upload Instructions

## Step-by-Step Guide to Upload Your DevOps Project to GitHub

---

## Prerequisites

1. **Git installed on your system**
   - Check: `git --version`
   - Download from: https://git-scm.com/downloads

2. **GitHub account**
   - Create at: https://github.com/join

---

## Option 1: Using Git Command Line (Recommended)

### Step 1: Create a New Repository on GitHub

1. Go to https://github.com
2. Click the **"+"** icon in the top-right corner
3. Select **"New repository"**
4. Fill in the details:
   - **Repository name:** `devops-intern-final`
   - **Description:** "Complete DevOps workflow implementation for internship assessment"
   - **Visibility:** Select **Public**
   - ⚠️ **DO NOT** check "Initialize this repository with a README" (we already have one)
5. Click **"Create repository"**

### Step 2: Initialize Git in Your Local Project

Open PowerShell in your project directory and run:

```powershell
cd C:\Users\Admin\Desktop\intern
git init
```

### Step 3: Configure Git (First Time Only)

```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 4: Add All Files to Git

```powershell
git add .
```

### Step 5: Commit Your Changes

```powershell
git commit -m "Initial commit: Complete DevOps workflow project"
```

### Step 6: Connect to GitHub Repository

Replace `YOUR-USERNAME` with your actual GitHub username:

```powershell
git remote add origin https://github.com/YOUR-USERNAME/devops-intern-final.git
```

### Step 7: Push to GitHub

For the first push, use:

```powershell
git branch -M main
git push -u origin main
```

If you're asked for credentials:
- **Username:** Your GitHub username
- **Password:** Use a Personal Access Token (see below)

---

## Creating a GitHub Personal Access Token (PAT)

Since GitHub no longer accepts passwords for Git operations, you need a token:

1. Go to https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name: "DevOps Project Upload"
4. Select scopes:
   - ✅ `repo` (Full control of private repositories)
5. Click **"Generate token"**
6. **Copy the token immediately** (you won't see it again!)
7. Use this token as your password when pushing

---

## Option 2: Using GitHub Desktop (GUI Method)

### Step 1: Install GitHub Desktop

Download from: https://desktop.github.com/

### Step 2: Sign in to GitHub Desktop

1. Open GitHub Desktop
2. Go to File → Options → Accounts
3. Sign in with your GitHub account

### Step 3: Add Your Repository

1. Click **"Add"** → **"Add existing repository"**
2. Navigate to: `C:\Users\Admin\Desktop\intern`
3. Click **"Add repository"**

### Step 4: Create Initial Commit

1. You'll see all your files listed
2. Write a commit message: "Initial commit: Complete DevOps workflow project"
3. Click **"Commit to main"**

### Step 5: Publish Repository

1. Click **"Publish repository"**
2. Name: `devops-intern-final`
3. Description: "Complete DevOps workflow implementation"
4. Uncheck **"Keep this code private"**
5. Click **"Publish repository"**

---

## Option 3: Using VS Code (If you have VS Code installed)

### Step 1: Open Project in VS Code

```powershell
cd C:\Users\Admin\Desktop\intern
code .
```

### Step 2: Initialize Git

1. Click the **Source Control** icon (third icon on left sidebar)
2. Click **"Initialize Repository"**

### Step 3: Stage and Commit

1. Click **"+"** next to "Changes" to stage all files
2. Type commit message: "Initial commit: Complete DevOps workflow project"
3. Click the **checkmark** to commit

### Step 4: Publish to GitHub

1. Click **"Publish to GitHub"** button
2. Choose **"Publish to GitHub public repository"**
3. Name: `devops-intern-final`
4. Select all files
5. Click **"OK"**

---

## Verifying Your Upload

After uploading, verify everything is correct:

1. Go to: `https://github.com/YOUR-USERNAME/devops-intern-final`
2. Check that you see:
   - ✅ README.md
   - ✅ hello.py
   - ✅ Dockerfile
   - ✅ .github/workflows/ci.yml
   - ✅ scripts/sysinfo.sh
   - ✅ nomad/hello.nomad
   - ✅ monitoring/loki_setup.txt

---

## Updating README with Your Information

Before submitting, update the README.md:

1. **Edit locally:**
   - Open `README.md` in a text editor
   - Replace `[Your Name Here]` with your actual name
   - Replace `[YOUR-USERNAME]` with your GitHub username (3 places)
   - Save the file

2. **Commit and push changes:**
   ```powershell
   git add README.md
   git commit -m "Update README with personal information"
   git push
   ```

---

## Activating GitHub Actions

After pushing, GitHub Actions will automatically run:

1. Go to your repository on GitHub
2. Click the **"Actions"** tab
3. You should see your CI/CD workflow running
4. Wait for it to complete (should show green checkmarks)

The status badge in your README will update automatically!

---

## Making Future Updates

Whenever you make changes:

```powershell
# Check status
git status

# Add changes
git add .

# Commit with a message
git commit -m "Describe your changes here"

# Push to GitHub
git push
```

---

## Troubleshooting

### Issue: "fatal: not a git repository"
**Solution:** Run `git init` first

### Issue: "fatal: remote origin already exists"
**Solution:** Run `git remote remove origin` then try adding again

### Issue: "Authentication failed"
**Solution:** Use a Personal Access Token instead of your password

### Issue: "Connection timeout"
**Solution:** Check your internet connection, or try:
```powershell
git config --global http.postBuffer 524288000
```

### Issue: Files not showing on GitHub
**Solution:** Make sure you committed and pushed:
```powershell
git status
git add .
git commit -m "Add remaining files"
git push
```

---

## Quick Reference Commands

```powershell
# Initialize repository
git init

# Check status
git status

# Stage all files
git add .

# Commit changes
git commit -m "Your message"

# Add remote repository
git remote add origin https://github.com/USERNAME/REPO.git

# Push to GitHub
git push -u origin main

# View remote URL
git remote -v

# View commit history
git log --oneline
```

---

## Final Checklist Before Submission

- [ ] Repository is public
- [ ] README.md has your name and date
- [ ] All required files are present
- [ ] GitHub Actions workflow is running successfully
- [ ] Status badge is showing in README
- [ ] No sensitive information (passwords, tokens) in code
- [ ] Repository URL is shareable

---

## Your Repository URL

After uploading, your project will be available at:

```
https://github.com/YOUR-USERNAME/devops-intern-final
```

Include this URL in your submission! 🎉

---

## Need Help?

- Git Documentation: https://git-scm.com/doc
- GitHub Docs: https://docs.github.com
- GitHub Support: https://support.github.com

---

**Good luck with your submission! 🚀**
