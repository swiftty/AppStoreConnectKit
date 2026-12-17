import Foundation

public struct GameCenterMatchmakingRuleCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterMatchmakingRuleCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingRules

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterMatchmakingRules,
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

extension GameCenterMatchmakingRuleCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRules
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var description: String

        public var type: `Type`

        public var expression: String

        public var weight: Double?

        public init(
            referenceName: String,
            description: String,
            type: `Type`,
            expression: String,
            weight: Double? = nil
        ) {
            self.referenceName = referenceName
            self.description = description
            self.type = type
            self.expression = expression
            self.weight = weight
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case description
            case type
            case expression
            case weight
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

extension GameCenterMatchmakingRuleCreateRequest.DataValue.Attributes {
    public struct `Type`: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var compatible: Self { Self(rawValue: "COMPATIBLE") }
        public static var distance: Self { Self(rawValue: "DISTANCE") }
        public static var match: Self { Self(rawValue: "MATCH") }
        public static var team: Self { Self(rawValue: "TEAM") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GameCenterMatchmakingRuleCreateRequest.DataValue.Relationships {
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

extension GameCenterMatchmakingRuleCreateRequest.DataValue.Relationships.RuleSet {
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

extension GameCenterMatchmakingRuleCreateRequest.DataValue.Relationships.RuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}
