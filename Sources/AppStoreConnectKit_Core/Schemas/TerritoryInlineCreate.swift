import Foundation

public struct TerritoryInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .territories

    public var id: String?

    public init(
        type: `Type` = .territories,
        id: String? = nil
    ) {
        self.type = type
        self.id = id
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
    }
}

extension TerritoryInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
