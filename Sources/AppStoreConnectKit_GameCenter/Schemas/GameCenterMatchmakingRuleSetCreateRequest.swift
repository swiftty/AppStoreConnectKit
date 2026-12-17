import Foundation

public struct GameCenterMatchmakingRuleSetCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterMatchmakingRuleSetCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingRuleSets

        public var attributes: Attributes

        public init(
            type: `Type` = .gameCenterMatchmakingRuleSets,
            attributes: Attributes
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension GameCenterMatchmakingRuleSetCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var ruleLanguageVersion: Int

        public var minPlayers: Int

        public var maxPlayers: Int

        public init(
            referenceName: String,
            ruleLanguageVersion: Int,
            minPlayers: Int,
            maxPlayers: Int
        ) {
            self.referenceName = referenceName
            self.ruleLanguageVersion = ruleLanguageVersion
            self.minPlayers = minPlayers
            self.maxPlayers = maxPlayers
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case ruleLanguageVersion
            case minPlayers
            case maxPlayers
        }
    }
}
