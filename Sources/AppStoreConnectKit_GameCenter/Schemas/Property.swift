import Foundation

public struct Property: Hashable, Codable, Sendable {
    public var key: String?

    public var value: String?

    public init(
        key: String? = nil,
        value: String? = nil
    ) {
        self.key = key
        self.value = value
    }

    private enum CodingKeys: String, CodingKey {
        case key
        case value
    }
}
