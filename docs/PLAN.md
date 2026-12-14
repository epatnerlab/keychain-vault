# Build plan

Status: proposed, December 13, 2026. The repository currently has a compilable app shell, CLI shell, and proposed item model. No secret-storage feature is implemented.

## Goal and scope

Build a macOS-first, open-source password manager with a usable desktop interface, a CLI, and app-owned macOS Keychain storage. The first release is local and single-user. Windows, Linux, cloud sync, team sharing, passkeys, and browser AutoFill are later decisions, not assumptions built into the first release.

The product should cover everyday 1Password workflows without copying its code, assets, name, or exact visual design. Observed behavior and sources are recorded in [the assessment](research/assessment.md).

## Milestones

| Milestone | Work | Acceptance check |
| --- | --- | --- |
| 0. Research baseline | Preserve the current app, CLI, architecture, and competitor findings; record uncertainty. | Every factual claim in the research docs is marked as observed, sourced, or proposed. No credentials or vault content are committed. |
| 1. Keychain proof of concept | Implement a small app-owned generic-password store; decide service/account naming, access control, and error handling. Test a signed app and CLI accessing the same test item. | Create, read, update, and delete one disposable item. Restart both processes and verify persistence. Document which signed processes can access the item and any access prompts. |
| 2. Local vault core | Define item IDs, metadata, protected fields, serialization, search, tags, and migration rules. Decide whether metadata is stored in Keychain or in a local index, and document the leakage tradeoff. | Round-trip test items of each supported type, recover from corrupt metadata, and show that search never exposes secrets in logs. |
| 3. Mac app | Implement item list, search, detail, create/edit, favorites, tags, archive, and recently deleted using a distinct native interface. | A user can complete those flows using test data with keyboard navigation and VoiceOver. No secret is displayed without an explicit action. |
| 4. CLI | Implement list, get, create, edit, delete, and password generation on the shared core. Define JSON output and shell-safe secret output. | App and CLI see the same test items. CLI errors are stable, and default output does not print secret fields. |
| 5. Import/export and recovery | Choose supported formats, validate imports, and design encrypted export or a clearly labeled plaintext option. Document backup and restore. | Test a round trip on disposable data and error cases. Confirm no export is written silently to a predictable path. |
| 6. Release preparation | Security review, threat model, signing/notarization, accessibility check, license, contributor guide, CI, and reproducible packaging. | Clean install on a second Mac test account, documented recovery, passing checks, and a published license. |

## Research to continue before feature parity claims

Inspect search, item editing, lock/unlock, import/export, password generation, and CLI-to-app behavior in the signed-in Teams test account. Use disposable items only. The existing static map identifies routes and components, but it does not prove feature behavior. Record each test's app version, steps, result, and limits in the research handoff. Keep screenshots and any vault exports out of Git.

## Decisions needed during implementation

1. Whether the CLI and app share Keychain items through an Apple Developer Team access group or another supported approach. Test the choice on signed builds before expanding the data model.
2. Whether all metadata belongs in Keychain or a local search index is acceptable. Titles, URLs, tags, and timestamps can reveal private information even without passwords.
3. What "vault" means for a local product: folders, security domains, or independent Keychains. Do not imply team sharing before it exists.
4. How to handle master lock, Touch ID, clipboard clearing, and device backups without claiming guarantees that Keychain alone does not provide.
5. Which import formats and license are appropriate for an open-source release.
