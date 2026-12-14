import Foundation

/// A proposed item model. No data is stored by this scaffold.
public enum VaultItemKind: String, CaseIterable, Codable, Sendable {
    case login
    case secureNote
    case password
}

public struct VaultItemSummary: Identifiable, Codable, Equatable, Sendable {
    public let id: UUID
    public var title: String
    public var kind: VaultItemKind

    public init(id: UUID = UUID(), title: String, kind: VaultItemKind) {
        self.id = id
        self.title = title
        self.kind = kind
    }
}
