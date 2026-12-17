import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRuleSet: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingRuleSets

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingRuleSets,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension GameCenterMatchmakingRuleSet {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var ruleLanguageVersion: Int?

        public var minPlayers: Int?

        public var maxPlayers: Int?

        public init(
            referenceName: String? = nil,
            ruleLanguageVersion: Int? = nil,
            minPlayers: Int? = nil,
            maxPlayers: Int? = nil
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

    public struct Relationships: Hashable, Codable, Sendable {
        public var teams: Teams?

        public var rules: Rules?

        public var matchmakingQueues: MatchmakingQueues?

        public init(
            teams: Teams? = nil,
            rules: Rules? = nil,
            matchmakingQueues: MatchmakingQueues? = nil
        ) {
            self.teams = teams
            self.rules = rules
            self.matchmakingQueues = matchmakingQueues
        }

        private enum CodingKeys: String, CodingKey {
            case teams
            case rules
            case matchmakingQueues
        }
    }
}

extension GameCenterMatchmakingRuleSet.Relationships {
    public struct Teams: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct Rules: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct MatchmakingQueues: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension GameCenterMatchmakingRuleSet.Relationships.Teams {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingTeams

        public var id: String

        public init(
            type: `Type` = .gameCenterMatchmakingTeams,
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

extension GameCenterMatchmakingRuleSet.Relationships.Teams.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTeams
    }
}

extension GameCenterMatchmakingRuleSet.Relationships.Rules {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingRules

        public var id: String

        public init(
            type: `Type` = .gameCenterMatchmakingRules,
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

extension GameCenterMatchmakingRuleSet.Relationships.Rules.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRules
    }
}

extension GameCenterMatchmakingRuleSet.Relationships.MatchmakingQueues {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingQueues

        public var id: String

        public init(
            type: `Type` = .gameCenterMatchmakingQueues,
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

extension GameCenterMatchmakingRuleSet.Relationships.MatchmakingQueues.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingQueues
    }
}
