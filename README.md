# SurvivorSolution

## Text Files

These are conventional filenames for particular purposes found in most code repositories:

`CHANGELOG.md` for write-ups & notes for changes

`CONTRIBUTING.md` explaining how to share changes using git/github. I've included step by step instructions.

And some addional dev note files:

`DEV_NOTES.md` developer notes. Implementation ideas and code examples.

`ASSET_NOTES.md` asset development notes

## BUG Report

List any bugs here:

- BUG #1:

## TODO Features

List desired features to be implemented:

- FEAT #1: Implement lootdrop

## Git Command Reference

Write git commands you need to reference frequently:

```sh
# ---- General Terminal Commands ----
pwd # print working directory (show the directory you are in)
cd  # change directory (folder)
ls  # list contents of current directory

# ---- Git Commands ----
git status
git log --oneline
git branch  # see the branches, the one you are on is highlighted

# IMPORTANT: make sure you are on your own branch
# Do Not run any of these commands on other branches
git add .   # add all files/directories in the directory you are in
git commit -m "Implemented essence drops" # commit (save snapshot of code)
git push    # push commits to gitHub, again make sure to only push to your own branch

git pull    # pull the code from github (for current branch), to get any changes since last time you pulled
git fetch   # fetch the changes from github, but without applying them yet, run `git status` to see whats different from your local version
```

## More Advanced Commands

```sh
# Show divergent branch commits
git log --oneline --all --graph --decorate
```

Git Archive Command (instead of zipping directly)

```sh
# Not needed if using git/github to pass code
# Run this inside your Godot project folder to zip it
git archive --format=zip HEAD -o project_export.zip
```
