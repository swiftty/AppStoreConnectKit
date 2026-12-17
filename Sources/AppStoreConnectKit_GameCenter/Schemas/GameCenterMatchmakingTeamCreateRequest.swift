import Foundation

public struct GameCenterMatchmakingTeamCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterMatchmakingTeamCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingTeams

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterMatchmakingTeams,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension GameCenterMatchmakingTeamCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTeams
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var minPlayers: Int

        public var maxPlayers: Int

        public init(
            referenceName: String,
            minPlayers: Int,
            maxPlayers: Int
        ) {
            self.referenceName = referenceName
            self.minPlayers = minPlayers
            self.maxPlayers = maxPlayers
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case minPlayers
            case maxPlayers
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var ruleSet: RuleSet

        public init(ruleSet: RuleSet) {
            self.ruleSet = ruleSet
        }

        private enum CodingKeys: String, CodingKey {
            case ruleSet
        }
    }
}

extension GameCenterMatchmakingTeamCreateRequest.DataValue.Relationships {
    public struct RuleSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterMatchmakingTeamCreateRequest.DataValue.Relationships.RuleSet {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingRuleSets

        public var id: String

        public init(
            type: `Type` = .gameCenterMatchmakingRuleSets,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterMatchmakingTeamCreateRequest.DataValue.Relationships.RuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}
