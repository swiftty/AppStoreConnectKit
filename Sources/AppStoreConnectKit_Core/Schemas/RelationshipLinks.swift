import Foundation

public struct RelationshipLinks: Hashable, Codable, Sendable {
    public var `self`: Link?

    public var related: Link?

    public init(
        self _self: Link? = nil,
        related: Link? = nil
    ) {
        self.`self` = _self
        self.related = related
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
        case related
    }
}
