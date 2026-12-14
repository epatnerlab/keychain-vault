# Working on this repository

Read `README.md`, `docs/PLAN.md`, `docs/DECISIONS.md`, and `docs/research/HANDOFF.md` before changing the product. The current app and CLI are scaffolds; never describe them as a working password manager.

Keep observed 1Password behavior separate from proposed features. Add version, steps, result, and limits to research notes when inspecting the test app. Use disposable data only. Do not add account credentials, recovery material, vault exports, screenshots with secrets, 1Password source code, or its assets to Git.

Use public Apple APIs for app-owned Keychain data. Validate signed app and CLI access before building features on a shared store. Keep the interface visually distinct. Update the plan and decisions when a prototype changes the architecture.

For report prose, apply the installed `humanizer` and `clean-user-facing-text` skills as a final review. Preserve facts, citations, dates, and uncertainty.
