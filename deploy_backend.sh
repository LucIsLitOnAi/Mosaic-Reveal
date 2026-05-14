#!/bin/bash

echo "🚀 Starte Backend Deployment Automation (Git & Render)"
echo "======================================================"

# Check if git is initialized
if [ -d .git ]; then
    echo "✅ Git Repository ist bereits initialisiert."
else
    echo "📦 Initialisiere neues Git Repository..."
    git init
fi

# Add all files
echo "➕ Füge Dateien zum Commit hinzu..."
git add .

# Commit changes
if git commit -m "feat: initial commit for render deployment" 2>/dev/null; then
    echo "💾 Erstelle Commit..."
else
    echo "ℹ️ Nichts zu committen (Working Tree sauber)."
fi

# Prompt for GitHub URL
echo ""
echo "HINWEIS: Du musst zuerst auf GitHub.com ein leeres Repository erstellen."
read -p "🔗 Bitte gib die URL deines GitHub-Repositories ein (z.B. https://github.com/user/repo.git): " REPO_URL

if [ -z "$REPO_URL" ]; then
    echo "❌ Fehler: Keine URL eingegeben. Abbruch."
    exit 1
fi

# Configure remote and push
echo "🌍 Konfiguriere Remote und lade Code hoch..."
git branch -M main

# Force update the origin URL in case it was set incorrectly before
if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "$REPO_URL"
else
    git remote add origin "$REPO_URL"
fi

if git push -u origin main; then
    echo "======================================================"
    echo "✅ Push erfolgreich! Render.com erkennt dieses Repository nun automatisch anhand der render.yaml."
else
    echo "======================================================"
    echo "❌ Fehler: Der Push ist fehlgeschlagen. Prüfe die URL und deine Internetverbindung."
    exit 1
fi
