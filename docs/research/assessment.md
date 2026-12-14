# 1Password macOS inspection and build decision

Checked on December 13, 2026, against 1Password 8.12.48 for Apple Silicon. This is an architecture and interface assessment for an independent, open-source password manager. It is not a complete specification of 1Password, and no stored vault item was opened or read.

## What is available

The app was reinstalled from [1Password's official Mac download](https://downloads.1password.com/mac/1Password.zip). macOS verifies the new app's AgileBits Inc. signature (`2BUA8C4S2C`). The prior installation and local support folders were moved to a dated Trash group during the reset. The `op` CLI is installed at version 2.33.1.

The inspection tool is [Craft Anything](https://github.com/storytold/craft-anything), which is separate from Factory's [Software Factory](https://factory.com/product/software-factory). Craft Anything's CLI was built from source at commit `44e20e7` in a temporary directory. [REA](https://github.com/morluto/rea) is another option, but it was not needed for this inspection. No Anycraft or EA skill was installed locally. Playwright controls web pages, so it is useful for the 1Password web app but does not inspect the native Mac window. Craft Anything's accessibility reader works for that window.

## Verified architecture

- Craft Anything identified an Electron app with `app.asar` as its packed interface. The arm64 main executable loads the Electron Framework. Evidence: `app_folder_explain` (`ev_50a49586f5fe4d8f59a4768c3c88b5f6ac1a91dfcbf477521d859e6ba1719ee8`) and `core_target_triage` (`ev_fbf38ca90d7db9b152c620e2cd0394e024b7cf211128fed2059d677bd64ad804`).
- Static mapping of `app.asar` found 423 source files examined out of 481 listed, a webpack bundle, React and React Router dependencies, four Electron window definitions, and 21 routes. Routes include item-list/edit views, Watchtower, CLI, SSH, and developer features. This is a partial static map; dynamic routes and runtime behavior were not tested. The mapping is stored locally at `/tmp/1password-js-app-map.json`.
- The app loads `Contents/Frameworks/index.node`, a 181 MB native module with strong Rust evidence. Its code also links Apple security and authentication frameworks. This supports an Electron interface plus native core architecture; it does not establish the exact boundary of each feature.
- The signed app has Apple's AutoFill credential-provider entitlement and 1Password-specific Keychain access groups. Evidence: `apple_signature_show` (`ev_17fd280c27661526c199b818c26f93f81d378f500fbaf4a144f764ef72226441`). These entitlements cannot be reused by an unrelated app. Apple's [Keychain access-group documentation](https://developer.apple.com/documentation/security/sharing-access-to-keychain-items-among-a-collection-of-apps) explains the isolation.
- Electron's embedded ASAR integrity check and “only load from ASAR” fuse are enabled. Inspection did not modify the app. Evidence: `js_electron_fuses_show` (`ev_bcdd4fb4df6103ece9923ac55ea4ba218d0e0cd0ad3956c9f7957e9540cafd2c`).

## What the CLI exposes

The installed `op --help` lists item, document, vault, account, group, user, plugin, service-account, Connect, and Events API management. It also exposes `read`, `inject`, and `run` for secret references and command execution. `op account list` currently reports zero locally configured CLI accounts, even though the Mac app is signed in; CLI-to-app behavior has not been tested. See [1Password CLI documentation](https://developer.1password.com/docs/cli/).

## Live interface observations

The Mac app is signed in to a Teams account. Craft Anything read 384 accessibility nodes when its main window was visible. The main navigation shows an account switcher, search, onboarding, All Items, Favorites, Watchtower, Developer, vaults, tags, Archive, Recently Deleted, and New Item. The current onboarding view has steps for the browser extension, importing passwords, and choosing an unlock method. These observations came from the running interface; they do not establish how those features are implemented.

A second Craft Anything read after reopening the app exposed the macOS menu bar, including Settings, Lock 1Password, Install 1Password CLI, and the 22 New Item commands. Evidence: `runtime-ui-read` (`ev_9ba72806fb399b0c3787620ebdc87d3bc5c7b55b0fcb91461b19f07073729eff`). The accessibility read returned only the first 120 nodes, so it is not a complete view of that state.

The New Item menu offers 22 categories: Login, Secure Note, Credit Card, Identity, API Credential, Document, Bank Account, Crypto Wallet, Database, Driver License, Email Account, Medical Record, Membership, Outdoor License, Passport, Password, Reward Program, SSH Key, Server, Social Security Number, Software License, and Wireless Router. An unsaved New Login editor shows title, username, password, website entries, additional fields, notes, location, tags, a vault selector, and Save. The editor was closed without creating an item. Temporary screen captures were removed after inspection.

A separate personal trial account was created during setup using the user-provided email address, with no payment method added. Its test credentials and Emergency Kit are stored in a restricted local folder at `~/.local/share/1password-test-setup/`. It is distinct from the Teams account used for the live interface observations.

## Existing solutions checked

A public web and GitHub search on December 13, 2026 found adjacent products, but no verified open-source app combining a full 1Password-style desktop vault interface, macOS Keychain storage, and a dedicated CLI. This is a bounded search result, not proof that no such project exists.

- [Apple Passwords](https://support.apple.com/guide/passwords/welcome/mac) is already a built-in, no-subscription Mac password interface. Its user guide describes passwords across Apple devices. It is the first product to try if the main need is managing website credentials, but it is not an open-source foundation for a new app.
- [Sigil](https://github.com/abderrahimghazali/sigil) is an MIT-licensed Swift menu-bar secret manager that stores credentials in Keychain. Its documented features include search, editing, password generation, and JSON import/export. Its README describes a popover, not a full desktop vault interface or CLI.
- [alfred-password-manager](https://github.com/alintuhut/alfred-password-manager) is an MIT-licensed Alfred workflow using Keychain. Its README leaves a graphical add-item flow, generator, and improved search on its TODO list.
- [MacPass](https://github.com/MacPass/MacPass) and [KeePassXC](https://keepassxc.org/) are mature open-source desktop interfaces for KeePass databases. [Bitwarden](https://bitwarden.com/open-source/) is another broad open-source option. They do not use the macOS Keychain as the complete vault backend described here.

Sigil is the closest small codebase to study or contribute to if Keychain storage matters most. Apple Passwords may already satisfy the everyday-use part of the goal. A new project remains justified if the required combination is a richer Mac interface, local Keychain-backed records, and a first-party CLI.

## Build implication

Craft Anything is useful for mapping the installed app and checking observable behavior. The static map and interface observations are still incomplete; the inspection did not recover a full product specification. For an open-source release, implement a distinct interface and an app-owned Keychain vault through Apple's public [Keychain Services API](https://developer.apple.com/documentation/security/keychain-services). Apple's [access-group rules](https://developer.apple.com/documentation/security/sharing-access-to-keychain-items-among-a-collection-of-apps) mean a new app cannot simply reuse 1Password's private Keychain group. Access to existing Apple Passwords records needs a separate supported integration or import path; it should not be assumed from Keychain access alone. A distinct interface also avoids copying 1Password's assets or exact visual design.

A practical first release would use SwiftUI for a Mac app, a small shared core for item models and search, Keychain Services for app-owned secrets, and a CLI that calls the same core. Start with Login, Secure Note, Password, tags, vault-like organization, search, generator, and import/export. Prototype lock behavior and secret handling before adding browser AutoFill or passkeys. Windows and Linux would need their own storage adapters; macOS Keychain is not a cross-platform backend.

The next useful inspections are search, item editing, lock/unlock, import/export, and CLI-to-app behavior using only test items. Preserve observations and tests, not 1Password source code or assets, in the open-source project.
