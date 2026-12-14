import SwiftUI
import VaultCore

@main
struct KeychainVaultApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationSplitView {
                List {
                    Label("All items", systemImage: "square.grid.2x2")
                    Label("Favorites", systemImage: "star")
                }
                .navigationTitle("Keychain Vault")
            } detail: {
                ContentUnavailableView(
                    "Vault storage is not connected",
                    systemImage: "key.horizontal",
                    description: Text("This app is a scaffold. See docs/PLAN.md before storing secrets.")
                )
            }
        }
    }
}
