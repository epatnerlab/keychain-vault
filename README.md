# Keychain Vault

An early macOS password-manager project. The intended product is a clear desktop interface and CLI backed by records the app owns in macOS Keychain. This repository is a **scaffold**, not a working password manager. It does not save, read, import, or sync secrets.

The starting point is an inspection of 1Password 8.12.48 and a search for existing tools. The findings are in [the assessment](docs/research/assessment.md). The app will use its own interface and public Apple APIs; the inspection is a reference for user workflows, not a source of code or visual assets.

## Start here

- [Build plan](docs/PLAN.md): milestones, acceptance checks, and dependencies.
- [Research handoff](docs/research/HANDOFF.md): what was inspected, where the evidence came from, and what remains untested.
- [Architecture decisions](docs/DECISIONS.md): current choices and open design questions.

## Local build

Requires macOS 14 or later and Swift 6. From this directory:

```sh
swift build
swift test
swift run kv --help
swift run KeychainVaultApp
```

The SwiftUI target is a placeholder window. `kv` supports only `--help` and `--version`. There is no Keychain implementation yet.

## Research and security boundaries

Use only disposable test items during behavior inspection. Keep account credentials, recovery kits, vault exports, screenshots containing secrets, proprietary source, and signing keys out of this repository. Do not commit generated binaries. The proposed app must use its own Keychain records; 1Password's signed access groups are unavailable to it.

The repository has no remote and has not been published. License selection is pending; until a license is added, the source is not offered under an open-source license.
