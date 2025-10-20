# Git Remotes Explained

## What is a "Remote"?

A **remote** is a link between your local git repository and a repository on a server (like GitHub, GitLab, etc.).

Think of it like a phone contact:
- Your **local repo** is on your computer
- The **remote repo** is on GitHub
- The **remote** is the saved connection between them

## Visual Example

```
Your Computer              GitHub
┌─────────────┐           ┌─────────────┐
│ guix-config │ ←remote→  │ guix-config │
│   (local)   │  "origin" │  (GitHub)   │
└─────────────┘           └─────────────┘
```

## Common Commands

### 1. View Remotes

```bash
git remote -v
```

**Output:**
```
origin  https://github.com/username/guix-config.git (fetch)
origin  https://github.com/username/guix-config.git (push)
```

This shows:
- Remote name: `origin` (default name)
- URL: Where it points to
- Operations: fetch (download) and push (upload)

### 2. Add a Remote (Manual Method)

```bash
git remote add origin https://github.com/username/guix-config.git
```

This creates the connection but doesn't upload anything yet.

### 3. Push to Remote

```bash
git push -u origin main
```

- `push`: Upload commits
- `-u`: Set upstream (remember this connection)
- `origin`: Remote name
- `main`: Branch name

## Using `gh` CLI (Automatic Method)

The `gh` CLI can do all of this in ONE command:

```bash
gh repo create guix-config --source=. --public --push
```

This automatically:
1. ✅ Creates repo on GitHub
2. ✅ Adds remote named "origin"
3. ✅ Pushes your commits

### What `--remote=origin` Means

When you see `--remote=origin` in `gh` commands:

```bash
gh repo create guix-config --source=. --remote=origin --push
```

This means:
- Create the GitHub repo
- **Automatically add a remote** called "origin" pointing to it
- Push your code

Without `--remote=origin`, you'd have to manually run:
```bash
git remote add origin https://github.com/username/guix-config.git
```

## Step-by-Step: What Happens

### Method 1: Manual (3 steps)

```bash
# Step 1: Create repo on GitHub (via web browser)
# Visit https://github.com/new

# Step 2: Add remote to your local repo
git remote add origin https://github.com/username/guix-config.git

# Step 3: Push your code
git push -u origin main
```

### Method 2: gh CLI (1 step)

```bash
# Does all 3 steps above automatically!
gh repo create guix-config --source=. --public --push
```

## Your Current Status

Right now, your repo is **local only**:

```bash
cd ~/guix-config
git remote -v
# (probably shows nothing)
```

## Three Ways to Publish to GitHub

### Option 1: Use the gh CLI Script (Easiest)

```bash
cd ~/guix-config
./.gh-create.sh
```

This will:
1. Check if `gh` is installed
2. Create the repo on GitHub
3. Add the remote automatically
4. Push your code

### Option 2: Use gh CLI Manually

```bash
cd ~/guix-config

# Login to GitHub (if needed)
gh auth login

# Create repo and push (all in one!)
gh repo create guix-config \
    --source=. \
    --public \
    --description "Clean GNU Guix system configuration" \
    --push
```

### Option 3: Manual Way

```bash
# 1. Create repo on GitHub website
#    Visit: https://github.com/new
#    Name: guix-config

# 2. Add remote
git remote add origin https://github.com/YOUR-USERNAME/guix-config.git

# 3. Push
git push -u origin main
```

## After Adding Remote

Once the remote is added, you can:

```bash
# Download changes from GitHub
git pull

# Upload changes to GitHub
git push

# See remote info
git remote -v
git remote show origin
```

## Multiple Remotes (Advanced)

You can have multiple remotes:

```bash
git remote add origin https://github.com/username/guix-config.git
git remote add gitlab https://gitlab.com/username/guix-config.git
git remote add backup https://git.example.com/username/guix-config.git
```

Then push to specific ones:
```bash
git push origin main    # Push to GitHub
git push gitlab main    # Push to GitLab
git push backup main    # Push to backup
```

## Summary

| Term | Meaning |
|------|---------|
| **Remote** | Connection between local and server repo |
| **origin** | Default name for the main remote |
| **Add remote** | Create the connection |
| **Push** | Upload commits to remote |
| **Pull** | Download commits from remote |
| **Fetch** | Download info without merging |

## TL;DR

**"Add a remote"** = **Connect your local git to GitHub**

Like adding a phone number to your contacts so you can call them later.

After adding it, you can `git push` (send) and `git pull` (receive) code.
