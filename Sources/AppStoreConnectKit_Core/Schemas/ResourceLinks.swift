import Foundation

public struct ResourceLinks: Hashable, Codable, Sendable {
    public var `self`: Link?

    public init(self _self: Link? = nil) {
        self.`self` = _self
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
    }
}
