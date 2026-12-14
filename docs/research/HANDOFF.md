# Research handoff

Checked December 13, 2026. Read [the full assessment](assessment.md) for the complete findings, source links, and Craft Anything evidence IDs. This page gives the next session a quick starting point.

## Completed

- Reinstalled 1Password 8.12.48 for Apple Silicon from the official download and verified its AgileBits signature. Installed `op` CLI 2.33.1.
- Built Craft Anything CLI from source at commit `44e20e7` in `/tmp/craft-anything-1password/target/release/craft-anything-cli`. This is separate from Factory Software Factory. No Anycraft or EA skill was installed locally.
- Mapped the installed app as an Electron/React interface with a Rust-linked native module. Found 21 static routes, four Electron window definitions, AutoFill entitlement, private Keychain groups, and enabled ASAR integrity controls. The full evidence identifiers are in the assessment. The partial static map was saved outside this repository at `/tmp/1password-js-app-map.json` and may not persist.
- Inspected the signed-in Teams app through Craft Anything accessibility and temporary screenshots. Recorded primary navigation, 22 New Item categories, and the blank Login editor. Closed the unsaved editor. No stored vault item was opened; no test item was created. Temporary captures were removed.
- Checked `op --help`. `op account list` showed no locally configured CLI account despite the Mac app sign-in, so CLI integration remains untested.
- Searched public web and GitHub results. Apple Passwords and Sigil are the closest adjacent solutions for everyday use and Keychain-backed secrets, respectively. The assessment includes the relevant links and search limits.

## Account and evidence handling

The Teams app was signed in by the user. A separate personal trial account was created during earlier setup; its credentials and Emergency Kit are outside this repository in a restricted local directory. Do not copy them, use the Teams password pasted into chat, or include either account's secrets in research artifacts. The Teams password was exposed in the conversation and should be rotated by the account owner.

Craft Anything evidence IDs identify tool observations from the inspection session, but this repository does not contain the tool's evidence store or 1Password source. Re-run any observation that must be independently verified. Use `runtime-ui-read --allow-run` for accessibility; the window may need to be foregrounded with `open -a /Applications/1Password.app`. A limited read can return menu-bar nodes before window nodes.

## Next session

1. Confirm the test account is still available without reusing the exposed password.
2. Inspect one workflow at a time with disposable data: search, create/edit, lock/unlock, import/export, and CLI integration.
3. Record observed results and unresolved questions here and in the assessment. Keep implementation choices in `docs/DECISIONS.md`.
4. Start milestone 1 with app-owned Keychain records. Do not treat Apple Passwords or 1Password records as accessible to this app without a documented, supported path.
