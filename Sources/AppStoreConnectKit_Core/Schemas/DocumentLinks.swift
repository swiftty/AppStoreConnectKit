import Foundation

public struct DocumentLinks: Hashable, Codable, Sendable {
    public var `self`: URL

    public init(self _self: URL) {
        self.`self` = _self
    }

    private enum CodingKeys: String, CodingKey {
        case `self`
    }
}
