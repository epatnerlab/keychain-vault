# Architecture decisions

These are starting choices, not completed features.

| Topic | Current choice | Reason and limit |
| --- | --- | --- |
| First platform | macOS 14+ and SwiftUI | It gives direct access to native controls and Apple security APIs. This is a build target, not a promise of equivalent behavior on older macOS versions. |
| Secret backend | App-owned macOS Keychain items via Keychain Services | A third-party app cannot reuse 1Password's private access group. The exact app/CLI sharing scheme still needs a signed-build prototype. |
| Code layout | `VaultCore`, `KeychainVaultApp`, and `kv` Swift Package targets | Separates proposed data types from interfaces. The current CLI and app are shells. |
| Interface | Original native design informed by observed workflows | Avoids copying 1Password source, assets, or exact look. |
| Cross-platform | Deferred storage adapters | macOS Keychain is unavailable as a backend on Windows and Linux. |
| License | Undecided | No open-source license has been granted yet. Select and add one before publishing the project as open source. |

## Data model caution

The current `VaultItemSummary` is a placeholder with an ID, title, and kind. It is not a storage or encryption format. Do not put real secrets in it. Define record versioning, protected-field handling, and migration behavior only after the Keychain proof of concept.
