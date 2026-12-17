import Foundation

public struct GameCenterActivityVersionUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterActivityVersionUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityVersions

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterActivityVersions,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension GameCenterActivityVersionUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fallbackUrl: String?

        public init(fallbackUrl: String? = nil) {
            self.fallbackUrl = fallbackUrl
        }

        private enum CodingKeys: String, CodingKey {
            case fallbackUrl
        }
    }
}
