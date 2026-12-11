#!/bin/sh
set -e

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

if ! command -v node >/dev/null 2>&1; then
  echo "Installing Node.js via Homebrew..."
  HOMEBREW_NO_AUTO_UPDATE=1 brew install node
fi

echo "Node: $(node -v), npm: $(npm -v)"

cd "$CI_PRIMARY_REPOSITORY_PATH"

if [ -z "$VITE_SUPABASE_URL" ] || [ -z "$VITE_SUPABASE_ANON_KEY" ]; then
  echo "WARNING: VITE_SUPABASE_URL or VITE_SUPABASE_ANON_KEY is not set in Xcode Cloud Environment Variables."
fi

echo "Installing npm dependencies..."
npm ci

echo "Building Vite web bundle..."
npm run build

echo "Syncing Capacitor iOS..."
npx cap sync ios
