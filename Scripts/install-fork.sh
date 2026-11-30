#!/bin/bash
# Build the fork as a Release app and install it over /Applications/Tinycast.app. docs/fork.md
set -euo pipefail
cd "$(dirname "$0")/.." || exit 1

app_id=com.abueammar.tinycast
installed=/Applications/Tinycast.app
built=.build/fork-release/Build/Products/Release/Tinycast.app

if ! security find-identity -p codesigning | grep -q '"Tinycast Self-Signed"'; then
    echo "✗ No \"Tinycast Self-Signed\" identity. Create it as docs/signing.md §1 describes." >&2
    exit 2
fi
if command -v brew >/dev/null && brew list --cask tinycast >/dev/null 2>&1; then
    echo "✗ Homebrew owns $installed. Run: brew uninstall --cask tinycast (without --zap)" >&2
    exit 2
fi

version=$(git describe --tags --abbrev=0 --match 'v[0-9]*' --exclude '*-*')
version=${version#v}
build=$(git rev-list --count HEAD)

DEVELOPER_DIR="${DEVELOPER_DIR:-/Applications/Xcode.app/Contents/Developer}" xcodebuild \
    -project Tinycast.xcodeproj -scheme Tinycast -configuration Release \
    -derivedDataPath .build/fork-release -quiet \
    MARKETING_VERSION="$version" CURRENT_PROJECT_VERSION="$build" build
codesign --verify --deep --strict "$built"

if pgrep -x Tinycast >/dev/null; then
    osascript -e "tell application id \"$app_id\" to quit"
    for _ in $(seq 40); do
        pgrep -x Tinycast >/dev/null || break
        sleep 0.25
    done
    if pgrep -x Tinycast >/dev/null; then
        echo "✗ Tinycast did not quit, so nothing was installed." >&2
        exit 1
    fi
fi

backup="$HOME/Backups/tinycast-$(date +%Y-%m-%d-%H%M%S)"
mkdir -p "$backup"
support="$HOME/Library/Application Support/$app_id"
[ -d "$support" ] && ditto "$support" "$backup/Application Support/$app_id"
defaults read "$app_id" >/dev/null 2>&1 && defaults export "$app_id" "$backup/$app_id.plist"
[ -d "$installed" ] && mv "$installed" "$backup/Tinycast.app"

ditto "$built" "$installed"
# Upstream's release key still verifies, so an automatic update would replace the fork.
defaults write "$app_id" automaticallyCheckForUpdates -bool false
open "$installed"
echo "✓ Installed Tinycast $version ($build). Backup: $backup"
