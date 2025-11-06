# Step 0: Set variables
$repoURL = "https://github.com/sisadek/babaji-ai-assistant.git"
$githubPagesURL = "https://sisadek.github.io/babaji-ai-assistant/manifest.json"
$projectDir = "C:\Users\DND\OneDrive\Desktop\babaji-ai-assistant"

# Step 1: Navigate to project
cd $projectDir

# Step 2: Initialize Git and commit local files
git init
git add .
git commit -m "Initial commit"

# Step 3: Connect to GitHub
git remote remove origin -ErrorAction SilentlyContinue
git remote add origin $repoURL
git branch -M main
git push -u origin main

# Step 4: Deploy dist/ folder to GitHub Pages
npm install -g gh-pages
gh-pages -d dist

Write-Output "`n✅ GitHub Pages deployed! Your app URL is: https://sisadek.github.io/babaji-ai-assistant/`n"

# Step 5: Install Bubblewrap (if not installed)
npm install -g @bubblewrap/cli

# Step 6: Initialize TWA project
bubblewrap init --manifest=$githubPagesURL

# Step 7: Build APK
bubblewrap build

Write-Output "`n✅ APK generated! Check the 'twa-project' folder for app-release-signed.apk`n"
