import Foundation

public struct PagedDocumentLinks: Hashable, Codable, Sendable {
    public var `self`: URL

    public var first: URL?

    public var next: URL?

    public init(
        self _self: URL,
        first: URL? = nil,
        next: URL? = nil
    ) {
        self.`self` = _self
        self.first = first
        self.next = next
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
        case first
        case next
    }
}
