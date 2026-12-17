import Foundation

public struct GameCenterMatchmakingRuleUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterMatchmakingRuleUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingRules

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterMatchmakingRules,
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

extension GameCenterMatchmakingRuleUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRules
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var description: String?

        public var expression: String?

        public var weight: Double?

        public init(
            description: String? = nil,
            expression: String? = nil,
            weight: Double? = nil
        ) {
            self.description = description
            self.expression = expression
            self.weight = weight
        }

        private enum CodingKeys: String, CodingKey {
            case description
            case expression
            case weight
        }
    }
}
