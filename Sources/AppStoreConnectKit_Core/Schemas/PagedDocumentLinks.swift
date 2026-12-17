import Foundation

public struct PagedDocumentLinks: Hashable, Codable, Sendable {
    public var `self`: Link

    public var first: Link?

    public var next: Link?

    public init(
        self _self: Link,
        first: Link? = nil,
        next: Link? = nil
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
