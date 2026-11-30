# Running the fork

The fork publishes no builds. `Scripts/install-fork.sh` builds it as a Release app and installs it
at `/Applications/Tinycast.app`. The build keeps upstream's bundle id, `com.abueammar.tinycast`, so
it opens the clipboard history, snippets, quicklinks, settings and hotkeys that upstream Tinycast
left on disk. Nothing needs exporting or importing.

## Set up once

1. Create the `Tinycast Self-Signed` identity as [signing.md](signing.md#1-create-the-tinycast-self-signed-identity-once)
   describes. A stable identity lets macOS keep the Accessibility grant across rebuilds.
2. If Homebrew installed upstream Tinycast, run `brew uninstall --cask tinycast`. Leave out
   `--zap`: it trashes the Application Support folder and the preferences.
3. Run `./Scripts/install-fork.sh`.
4. In Tinycast, grant Accessibility when asked, and turn on the login item if you want one. macOS
   ties both to the signature, so the upstream app's grants don't carry over.

## Install an update

1. On `main`, merge upstream and push the result:

   ```sh
   git fetch upstream
   git merge upstream/main
   git push origin main
   ```

   If `README.md` conflicts, keep the fork's version and carry over only the upstream changes that
   apply to the fork.

2. Run `./Scripts/install-fork.sh`.

The script quits Tinycast before it swaps the app. Each run backs up the Application Support folder,
the preferences and the previous app to `~/Backups/tinycast-<time>/`. Delete old backups by hand.

## Keep automatic updates off

The fork carries upstream's `TinycastUpdatePublicKey`, so the updater trusts upstream's releases
and would install one over the fork. The script turns off **Automatically check for updates** on
every install. Leave it off, and skip **Check for Updates** in the palette, the menu and About.

## Limits of a local build

- iCloud Sync needs a provisioning profile and an Apple team, so it stays off.
- Keychain secrets that the upstream app saved, such as AI provider keys, can prompt for access or
  need entering again.

## Restore a backup

1. Quit Tinycast.
2. Replace `~/Library/Application Support/com.abueammar.tinycast` with the copy in the backup.
3. Run `defaults import com.abueammar.tinycast <backup>/com.abueammar.tinycast.plist`.
4. To go back to the previous app as well, move `<backup>/Tinycast.app` to `/Applications`.
