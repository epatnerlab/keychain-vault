import Foundation
import Testing
@testable import VaultCore

@Test func itemKindRoundTrips() throws {
    let item = VaultItemSummary(title: "Example", kind: .login)
    let data = try JSONEncoder().encode(item)
    let decoded = try JSONDecoder().decode(VaultItemSummary.self, from: data)
    #expect(decoded == item)
}
