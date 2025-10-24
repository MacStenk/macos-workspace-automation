# GitHub Repository Setup Guide

This guide helps you publish this project to GitHub.

> 📚 **Related Documentation:**
> - [README.md](README.md) - Main project overview
> - [DOCUMENTATION.md](DOCUMENTATION.md) - Detailed German guide
> - [FAQ.md](FAQ.md) - Frequently asked questions
> - [CONTRIBUTING.md](CONTRIBUTING.md) - How to contribute

---

## Prerequisites

- GitHub account (if you don't have one: [github.com/signup](https://github.com/signup))
- Git installed on your Mac (check with `git --version`)
- Terminal access
- macOS Workspace Automation files ready

---

## Step 1: Configure Git Identity

**IMPORTANT:** Set this up first for proper GitHub attribution!

```bash
# Your name (will be public)
git config --global user.name "Steven Noack"

# Privacy-safe email (no spam!)
git config --global user.email "MacStenk@users.noreply.github.com"

# Verify settings
git config --global user.name
git config --global user.email
```

> 🔒 **Why noreply email?**
> - Prevents spam
> - Keeps your real email private
> - Still links commits to your GitHub profile
> - Professional best practice

---

## Step 2: Initialize Git Repository

```bash
# Navigate to your project
cd ~/dev/automations/macos-workspace-automation

# Initialize Git
git init

# Add all files
git add .

# First commit!
git commit -m "Initial commit: macOS Workspace Automation"
```

**Expected output:**
```
Initialized empty Git repository in /Users/steven/dev/automations/macos-workspace-automation/.git/
[main (root-commit) abc1234] Initial commit: macOS Workspace Automation
 X files changed, Y insertions(+)
```

---

## Step 3: Create GitHub Repository

### On GitHub.com:

1. Go to [github.com/new](https://github.com/new)
2. Fill in:
   - **Repository name:** `macos-workspace-automation`
   - **Description:** `Automatically start and position your apps on macOS - perfect for dual monitor setups!`
   - **Visibility:** ✅ **Public** (recommended for portfolio!)
   - **Initialize:**
     - ❌ Do NOT add README (you already have one)
     - ❌ Do NOT add .gitignore (you already have one)
     - ✅ Add License: MIT
3. Click **"Create repository"**

---

## Step 4: Connect and Push

GitHub will show you commands. Use these:

```bash
# Add GitHub as remote
git remote add origin https://github.com/MacStenk/macos-workspace-automation.git

# Rename branch to 'main' (modern convention)
git branch -M main

# Push to GitHub!
git push -u origin main
```

**What this does:**
- `remote add origin`: Links your local repo to GitHub
- `branch -M main`: Renames master → main
- `push -u origin main`: Uploads everything to GitHub

**First push output:**
```
Enumerating objects: X, done.
Counting objects: 100% (X/X), done.
Delta compression using up to Y threads
Compressing objects: 100% (X/X), done.
Writing objects: 100% (X/X), Z KiB | M KiB/s, done.
Total X (delta Y), reused 0 (delta 0), pack-reused 0
To https://github.com/MacStenk/macos-workspace-automation.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

🎉 **Your repo is now live at:**
`https://github.com/MacStenk/macos-workspace-automation`

---

## Step 5: Configure Repository Settings

### Add Topics/Tags

Topics help people discover your repo!

**How to add:**
1. Go to your repo on GitHub
2. Click the ⚙️ gear icon next to "About" (top right)
3. Add these topics:

**Essential Topics:**
```
macos
applescript
automation
productivity
window-management
dual-monitor
workspace
developer-tools
```

**Optional Topics:**
```
dotfiles
macos-tools
applescript-script
productivity-tools
workspace-automation
```

### Update Description

In the same "About" section:
- **Description:** `Automatically start and position your apps on macOS with a single click. Perfect for dual monitor setups! Native AppleScript solution with zero dependencies.`
- **Website:** `https://stevennoack.de` (your personal site)
- ✅ Check "Releases"
- ✅ Check "Packages"

### Social Preview Image (Optional but Recommended!)

Create a preview image (1280x640px) showing:
- Your dual monitor setup
- App windows positioned
- Clean & professional

**Upload:**
Settings → Social preview → Upload an image

---

## Step 6: Enable Repository Features

### In Settings → General:

**Features:**
- ✅ **Issues** - For bug reports & feature requests
- ✅ **Discussions** - Community Q&A (optional)
- ❌ **Projects** - Not needed yet
- ❌ **Wiki** - Not needed (use README/Docs)

**Pull Requests:**
- ✅ Allow squash merging
- ✅ Allow rebase merging
- ✅ Automatically delete head branches

---

## Step 7: Pin Repository to Profile

Make this repo visible on your profile!

**Your Profile:** `github.com/MacStenk`

1. Go to your profile
2. Click "Customize your pins"
3. Select this repo
4. Save

**Why?**
- Shows your best work
- Portfolio for codeback.de clients
- First impression for visitors

---

## Step 8: Create First Release (v1.0.0)

### Create Git Tag:

```bash
# Create annotated tag
git tag -a v1.0.0 -m "Initial release - macOS Workspace Automation"

# Push tag to GitHub
git push origin v1.0.0
```

### On GitHub:

1. Go to your repo
2. Click **"Releases"** (right sidebar)
3. Click **"Create a new release"**
4. Fill in:
   - **Choose a tag:** v1.0.0
   - **Release title:** `v1.0.0 - Initial Release`
   - **Description:**

```markdown
## 🎉 First Release!

Automatically start and position your apps on macOS with a single click.

### ✨ Features
- One-click workspace launch
- Perfect window positioning for dual/triple monitors
- Zero dependencies (native macOS only)
- Easy customization
- Auto-start on login support

### 📦 What's Included
- Window position reading script
- Workspace launcher script  
- Example configurations
- Complete documentation (English & German)

### 🚀 Quick Start
See [README.md](README.md) for installation instructions.

### 📚 Documentation
- [English Quick Guide](README.md)
- [German Detailed Guide](DOCUMENTATION.md)
- [FAQ](FAQ.md)

**Full Changelog**: https://github.com/MacStenk/macos-workspace-automation/commits/v1.0.0
```

5. Click **"Publish release"**

---

## Step 9: Share Your Work! 🚀

### Reddit (High Impact!)

**Best Subreddits:**

1. **r/macOS** (1M+ members)
   - Post title: "I built a free macOS workspace automation tool [Open Source]"
   - Best day: Tuesday or Thursday
   - Best time: 9-11 AM EST (15-17 Uhr DE)

2. **r/productivity** (500k+ members)
   - Post title: "Free tool to save 30+ hours/year on window management"

3. **r/macapps** (100k+ members)
   - Perfect audience for your tool

**Post Template:**
```markdown
Title: I built a free macOS workspace automation tool [Open Source]

Body:
After years of manually positioning windows every morning, 
I built this simple AppleScript solution.

✨ Features:
- One-click workspace launch
- Perfect for dual monitors
- Zero dependencies (native macOS)
- Takes 30 seconds to setup
- Completely free & open source

🔗 GitHub: [link to your repo]

It uses native AppleScript, so no additional software needed. 
Would love your feedback!

[Screenshot/GIF of it in action]
```

### Hacker News

URL: `news.ycombinator.com`

**Post as:**
```
Title: Show HN: macOS Workspace Automation (native AppleScript)
URL: https://github.com/MacStenk/macos-workspace-automation
```

**When to post:**
- Weekday mornings (US time)
- 8-10 AM EST

### Other Platforms

- **Twitter/X:** Tag #macOS #productivity #opensource
- **LinkedIn:** Professional network, great for codeback.de visibility
- **Product Hunt:** Later, when you have more traction
- **Your website:** Blog post on stevennoack.de

---

## Step 10: Cross-Link Your Projects

### Add to Profile README

Create a profile README repo: `MacStenk/MacStenk`

```markdown
# Hi, I'm Steven 👋

## 🚀 Projects

### [codeback.de](https://codeback.de)
JAMstack websites for coaches & consultants

### [quantenbeatz](https://quantenbeatz.com)
Techno curation since 1991

### Open Source
- [macOS Workspace Automation](https://github.com/MacStenk/macos-workspace-automation)
- More coming soon...
```

### Link from Your Websites

**On stevennoack.de:**
```
"Check out my open source work on GitHub"
→ Link to github.com/MacStenk
```

**On codeback.de:**
```
Portfolio section:
"Technical work: github.com/MacStenk"
→ Shows you can code!
```

---

## Maintenance & Updates

### Regular Updates

```bash
# After making changes to your files
git add .
git commit -m "Add feature X" # or "Fix bug Y"
git push
```

### Semantic Versioning

Follow this convention:

- **v1.0.0** → **v2.0.0** (Major: Breaking changes)
- **v1.0.0** → **v1.1.0** (Minor: New features)
- **v1.0.0** → **v1.0.1** (Patch: Bug fixes)

**Examples:**
```bash
# Bug fix
git tag -a v1.0.1 -m "Fix window positioning on M1 Macs"
git push origin v1.0.1

# New feature
git tag -a v1.1.0 -m "Add support for triple monitor setups"
git push origin v1.1.0
```

### Keep Repository Active

**Weekly (if possible):**
- Respond to issues
- Answer questions
- Update README if needed

**Monthly:**
- Review pull requests
- Add improvements
- Update documentation

**Why?**
- Active repos get more stars
- Shows you care
- Builds community
- Great for codeback.de portfolio

---

## Pro Tips 💡

### 1. Star Your Own Repo
Yes, really! Shows pride in your work.

### 2. Use GitHub Insights
`Your Repo → Insights → Traffic`
- See who visits
- Track referrers
- Monitor clones

### 3. Respond Fast
First 24 hours after posting are critical!
- Answer questions
- Fix reported bugs
- Thank people for stars

### 4. Create Issues Yourself
Even for planned features:
- "Feature: Add triple monitor support"
- Shows roadmap
- Invites contributions

### 5. Use Discussions
Enable for:
- Q&A
- Show & Tell
- Ideas

### 6. Link Back from README
Every repo should link to:
- Your profile
- Your website
- Your other projects

**Example footer for README:**
```markdown
---

## 👤 Author

**Steven Noack**

- 🌐 Website: [stevennoack.de](https://stevennoack.de)
- 💻 GitHub: [@MacStenk](https://github.com/MacStenk)
- 💼 Business: [codeback.de](https://codeback.de) - JAMstack sites for coaches
- 🎵 Music: [quantenbeatz.com](https://quantenbeatz.com) - Techno since 1991

*Part of a holistic digital ecosystem*
```

---

## Troubleshooting

### "Authentication failed"
**Solution:** Use Personal Access Token instead of password
1. GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. Select scopes: `repo`
4. Use token as password

### "Permission denied (publickey)"
**Solution:** Set up SSH key
```bash
ssh-keygen -t ed25519 -C "MacStenk@users.noreply.github.com"
cat ~/.ssh/id_ed25519.pub
```
Copy output and add to: GitHub → Settings → SSH Keys

### "fatal: not a git repository"
**Solution:** You're in wrong directory
```bash
cd ~/dev/automations/macos-workspace-automation
git status  # Should show git info
```

---

## Useful Commands

```bash
# Check repository status
git status

# See commit history
git log --oneline

# Undo last commit (keep changes)
git reset --soft HEAD~1

# View remote URL
git remote -v

# Update from GitHub
git pull

# Delete branch
git branch -d branch-name
```

---

## Next Steps

After publishing:

1. ✅ **Wait 24 hours** - Let GitHub index your repo
2. ✅ **Post to Reddit** - Drive initial traffic
3. ✅ **Engage actively** - Respond to all comments/issues
4. ✅ **Monitor stars** - Track growth
5. ✅ **Update regularly** - Show it's maintained

**Goal Timeline:**
- Week 1: Get repo live + first Reddit post
- Week 2: 50-100 stars
- Month 1: 200-500 stars
- Month 3: First contributors!

---

## Resources

**Git & GitHub:**
- [GitHub Docs](https://docs.github.com)
- [Git Basics](https://git-scm.com/book/en/v2)
- [Markdown Guide](https://www.markdownguide.org/)

**Community:**
- [GitHub Community](https://github.community/)
- [GitHub Discussions](https://github.com/MacStenk/macos-workspace-automation/discussions)

**Your Ecosystem:**
- [stevennoack.de](https://stevennoack.de) - Personal hub
- [codeback.de](https://codeback.de) - Business site
- [quantenbeatz.com](https://quantenbeatz.com) - Music project

---

## Need Help?

- 📖 Read the [FAQ](FAQ.md)
- 💬 Open a [Discussion](https://github.com/MacStenk/macos-workspace-automation/discussions)
- 🐛 Report [Issues](https://github.com/MacStenk/macos-workspace-automation/issues)
- 📧 Contact: [stevennoack.de](https://stevennoack.de)

---

**You got this! 🚀**

Remember: Your first repo is a big step. Take it slow, follow the guide, and you'll be fine!

**Welcome to GitHub, Steven!** 🏠

---

*Last updated: 2025-10-24*  
*Part of the codeback.de ecosystem*
