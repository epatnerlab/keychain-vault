import Foundation
import VaultCore

@main
struct VaultCLI {
    static func main() {
        let argument = CommandLine.arguments.dropFirst().first
        if argument == nil || argument == "--help" || argument == "-h" {
            print("kv: Keychain Vault CLI scaffold")
            print("Usage: kv --help | --version")
            print("Secret storage and item commands are not implemented yet.")
            return
        }
        if argument == "--version" {
            print("kv 0.0.0-scaffold")
            return
        }
        fputs("Unknown command. Run kv --help.\n", stderr)
        exit(EXIT_FAILURE)
    }
}
