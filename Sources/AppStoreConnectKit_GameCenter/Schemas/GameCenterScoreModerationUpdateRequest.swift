import Foundation

public struct GameCenterScoreModerationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterScoreModerationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterScoreModerations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterScoreModerations,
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

extension GameCenterScoreModerationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterScoreModerations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var blocked: Bool?

        public init(blocked: Bool? = nil) {
            self.blocked = blocked
        }

        private enum CodingKeys: String, CodingKey {
            case blocked
        }
    }
}
