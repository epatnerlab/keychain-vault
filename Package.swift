// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "KeychainVault",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "VaultCore", targets: ["VaultCore"]),
        .executable(name: "KeychainVaultApp", targets: ["KeychainVaultApp"]),
        .executable(name: "kv", targets: ["kv"])
    ],
    targets: [
        .target(name: "VaultCore"),
        .executableTarget(name: "KeychainVaultApp", dependencies: ["VaultCore"]),
        .executableTarget(name: "kv", dependencies: ["VaultCore"]),
        .testTarget(name: "VaultCoreTests", dependencies: ["VaultCore"])
    ]
)
