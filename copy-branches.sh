#!/bin/bash

# Add remote repositories and fetch
echo "Adding remotes..."
git remote add storyforge https://github.com/sphilius/storyforge.git 2>/dev/null || echo "Remote storyforge already exists"
git fetch storyforge

git remote add director-os https://github.com/sphilius/director-os.git 2>/dev/null || echo "Remote director-os already exists"
git fetch director-os

git remote add director-mode-gemini https://github.com/sphilius/director-mode-gemini.git 2>/dev/null || echo "Remote director-mode-gemini already exists"
git fetch director-mode-gemini

echo ""
echo "Creating local branches prefixed with 'storyforge-'..."
for branch in $(git branch -r | grep 'storyforge/' | grep -v 'HEAD'); do
    local_name="storyforge-${branch#*storyforge/}"
    local_name=$(echo "$local_name" | xargs)
    remote_branch=$(echo "$branch" | xargs)
    git branch "$local_name" "$remote_branch" 2>/dev/null || echo "Branch $local_name already exists"
done

echo ""
echo "Creating local branches prefixed with 'director-os-'..."
for branch in $(git branch -r | grep 'director-os/' | grep -v 'HEAD'); do
    local_name="director-os-${branch#*director-os/}"
    local_name=$(echo "$local_name" | xargs)
    remote_branch=$(echo "$branch" | xargs)
    git branch "$local_name" "$remote_branch" 2>/dev/null || echo "Branch $local_name already exists"
done

echo ""
echo "Creating local branches prefixed with 'director-mode-gemini-'..."
for branch in $(git branch -r | grep 'director-mode-gemini/' | grep -v 'HEAD'); do
    local_name="director-mode-gemini-${branch#*director-mode-gemini/}"
    local_name=$(echo "$local_name" | xargs)
    remote_branch=$(echo "$branch" | xargs)
    git branch "$local_name" "$remote_branch" 2>/dev/null || echo "Branch $local_name already exists"
done

echo ""
echo "Pushing all new branches to origin..."
# Push all local branches prefixed with the remote names
for b in $(git branch | grep -E 'storyforge-|director-os-|director-mode-gemini-' | xargs); do
  # Let's execute standard git command
  /usr/bin/git push origin $b
done

echo "Done!"
