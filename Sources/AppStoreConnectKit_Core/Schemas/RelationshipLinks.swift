import Foundation

public struct RelationshipLinks: Hashable, Codable, Sendable {
    public var `self`: URL?

    public var related: URL?

    public init(
        self _self: URL? = nil,
        related: URL? = nil
    ) {
        self.`self` = _self
        self.related = related
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
        case related
    }
}
