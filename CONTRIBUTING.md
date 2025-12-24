# Git Workflow Instructions

## For Michael

Ask ChatGPT or Google AI if you are ever unsure what to do or ask me. Its possible that git commands might be different for your version.
Possibly the `checkout` command is different.

Goal: Michael only works on his own branch (`mooki`) and does not touch `main`. Pull updates from `main` to stay in sync and create pull requests when ready.

IMPORTANT: be sure of what branch you are on before running commands. `main` is for the stable up-to-date working version of the code. You update your `mooki` version from `main` but don't update `main` with your changes directly, I will merge any changes you make to `mooki` into `main`. This is to prevent/minimize conflicting code.

### Step 1 — Clone the repository (if not already done)

Use `git clone <repo-url>` and `cd <repo-folder>`.

**Note:** Replace `<repo-url>` with the URL of the repository you get from the green "Code" button on GitHub — do not type `<repo-url>` literally. Only need to do this step once.

### Step 2 — Check which branch you are on

Use `git branch` to list branches. Switch to your branch with `git checkout mooki`.

### Step 3 — Pull updates from main (to stay up-to-date)

Fetch updates with `git fetch origin`. Switch to main: `git checkout main` and pull: `git pull origin main`. Then go back to your branch: `git checkout mooki` and merge main: `git merge main`. Resolve any conflicts locally.

Note: conflicts are where the code is too different to just simply combine the two versions, so the code must be gone through to manually fix the conflicts.

### Step 4 — Work on your code

Make changes, then stage and commit them with `git add .` and `git commit -m "Descriptive message of your changes"`.

### Step 5 — Push changes to your branch

Use `git push origin mooki`.

### Step 6 — Notify main developer

Either open a Pull Request on GitHub targeting `main` or message that your branch is updated. Do not commit directly to `main`.

Notes:

- Stick to the `mooki` branch
- Always pull from `main` before starting work to reduce conflicts.

TIP: `git log --oneline` will show commit history.
