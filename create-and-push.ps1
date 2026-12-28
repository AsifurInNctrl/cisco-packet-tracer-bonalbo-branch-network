$ErrorActionPreference = "Stop"
$RepoName = "cisco-packet-tracer-bonalbo-branch-network"
$Description = "Cisco Packet Tracer branch LAN with three VLANs, router-on-a-stick, DHCP, wireless access, and basic switch hardening."

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is not installed. Install Git for Windows, then rerun this script."
}
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) is not installed. Install it from https://cli.github.com/ and rerun this script."
}

gh auth status
if ($LASTEXITCODE -ne 0) {
    throw "Sign in first with: gh auth login"
}

if (-not (Test-Path ".git")) {
    git init
    if ($LASTEXITCODE -ne 0) { throw "Could not initialize the local Git repository." }
}

git branch -M main
git add .
if ($LASTEXITCODE -ne 0) { throw "Could not stage project files." }

$Changes = git status --porcelain
if ($LASTEXITCODE -ne 0) { throw "Could not inspect Git status." }
if ($Changes) {
    git commit -m "Add Cisco Packet Tracer Bonalbo branch network project"
    if ($LASTEXITCODE -ne 0) { throw "Git commit failed. Check your Git name and email settings." }
}

# Push to the repository that already exists, or create it if it does not.
$RepoExists = $false
gh repo view $RepoName *> $null
if ($LASTEXITCODE -eq 0) { $RepoExists = $true }

if ($RepoExists) {
    $Login = gh api user --jq .login
    if ($LASTEXITCODE -ne 0) { throw "Could not determine the authenticated GitHub username." }
    $RemoteUrl = "https://github.com/$Login/$RepoName.git"

    $Origin = git remote get-url origin 2>$null
    if ($LASTEXITCODE -eq 0) {
        if ($Origin -ne $RemoteUrl) {
            git remote set-url origin $RemoteUrl
            if ($LASTEXITCODE -ne 0) { throw "Could not update the origin remote." }
        }
    } else {
        git remote add origin $RemoteUrl
        if ($LASTEXITCODE -ne 0) { throw "Could not add the origin remote." }
    }

    git push -u origin main
    if ($LASTEXITCODE -ne 0) { throw "Push failed. Check repository access and branch protection." }
} else {
    gh repo create $RepoName --public --source . --remote origin --push --description $Description
    if ($LASTEXITCODE -ne 0) {
        throw "Repository creation or push failed. Check your GitHub permissions and gh auth status."
    }
}

$Login = gh api user --jq .login
if ($LASTEXITCODE -ne 0) { throw "Push completed, but could not retrieve the repository URL." }
Write-Host "Published: https://github.com/$Login/$RepoName"
