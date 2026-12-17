import Foundation

public struct DocumentLinks: Hashable, Codable, Sendable {
    public var `self`: Link

    public init(self _self: Link) {
        self.`self` = _self
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
    }
}
