# Add remote repositories and fetch
Write-Host "Adding remotes..."

$ErrorActionPreference = "SilentlyContinue"
git remote add storyforge https://github.com/sphilius/storyforge.git
$ErrorActionPreference = "Continue"
git fetch storyforge

$ErrorActionPreference = "SilentlyContinue"
git remote add director-os https://github.com/sphilius/director-os.git
$ErrorActionPreference = "Continue"
git fetch director-os

$ErrorActionPreference = "SilentlyContinue"
git remote add director-mode-gemini https://github.com/sphilius/director-mode-gemini.git
$ErrorActionPreference = "Continue"
git fetch director-mode-gemini

Write-Host ""
Write-Host "Creating local branches prefixed with 'storyforge-'..."
$storyforgeBranches = git branch -r | Select-String "storyforge/" | Where-Object { $_ -notmatch "HEAD" }
foreach ($branchObj in $storyforgeBranches) {
    $branch = $branchObj.Line.Trim()
    $local_name = "storyforge-" + $branch.Substring("storyforge/".Length)
    $ErrorActionPreference = "SilentlyContinue"
    git branch $local_name $branch
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Created branch $local_name"
    }
    $ErrorActionPreference = "Continue"
}

Write-Host ""
Write-Host "Creating local branches prefixed with 'director-os-'..."
$directorOsBranches = git branch -r | Select-String "director-os/" | Where-Object { $_ -notmatch "HEAD" }
foreach ($branchObj in $directorOsBranches) {
    $branch = $branchObj.Line.Trim()
    $local_name = "director-os-" + $branch.Substring("director-os/".Length)
    $ErrorActionPreference = "SilentlyContinue"
    git branch $local_name $branch
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Created branch $local_name"
    }
    $ErrorActionPreference = "Continue"
}

Write-Host ""
Write-Host "Creating local branches prefixed with 'director-mode-gemini-'..."
$geminiBranches = git branch -r | Select-String "director-mode-gemini/" | Where-Object { $_ -notmatch "HEAD" }
foreach ($branchObj in $geminiBranches) {
    $branch = $branchObj.Line.Trim()
    $local_name = "director-mode-gemini-" + $branch.Substring("director-mode-gemini/".Length)
    $ErrorActionPreference = "SilentlyContinue"
    git branch $local_name $branch
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Created branch $local_name"
    }
    $ErrorActionPreference = "Continue"
}

Write-Host ""
Write-Host "Pushing all new branches to origin..."
# Get all branches starting with the prefixes
$allBranches = git branch --format="%(refname:short)" | Select-String -Pattern "^(storyforge-|director-os-|director-mode-gemini-)"
foreach ($bObj in $allBranches) {
    $b = $bObj.Line.Trim()
    Write-Host "Pushing $b..."
    & "git" "push" "origin" $b
}

Write-Host "Done!"
