import Foundation

public struct IntegerRange: Hashable, Codable, Sendable {
    public var minimum: Int?

    public var maximum: Int?

    public init(
        minimum: Int? = nil,
        maximum: Int? = nil
    ) {
        self.minimum = minimum
        self.maximum = maximum
    }

    private enum CodingKeys: String, CodingKey {
        case minimum
        case maximum
    }
}
