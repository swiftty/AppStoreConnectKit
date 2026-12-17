import Foundation

public struct AppMediaStateError: Hashable, Codable, Sendable {
    public var code: String?

    public var description: String?

    public init(
        code: String? = nil,
        description: String? = nil
    ) {
        self.code = code
        self.description = description
    }

    private enum CodingKeys: String, CodingKey {
        case code
        case description
    }
}
