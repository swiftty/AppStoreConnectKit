import Foundation

public struct ResourceLinks: Hashable, Codable, Sendable {
    public var `self`: URL?

    public init(self _self: URL? = nil) {
        self.`self` = _self
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
    }
}
