import Foundation

public struct GameCenterMatchmakingQueueCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterMatchmakingQueueCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingQueues

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterMatchmakingQueues,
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

extension GameCenterMatchmakingQueueCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingQueues
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var classicMatchmakingBundleIds: [String]?

        public init(
            referenceName: String,
            classicMatchmakingBundleIds: [String]? = nil
        ) {
            self.referenceName = referenceName
            self.classicMatchmakingBundleIds = classicMatchmakingBundleIds
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case classicMatchmakingBundleIds
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var ruleSet: RuleSet

        public var experimentRuleSet: ExperimentRuleSet?

        public init(
            ruleSet: RuleSet,
            experimentRuleSet: ExperimentRuleSet? = nil
        ) {
            self.ruleSet = ruleSet
            self.experimentRuleSet = experimentRuleSet
        }

        private enum CodingKeys: String, CodingKey {
            case ruleSet
            case experimentRuleSet
        }
    }
}

extension GameCenterMatchmakingQueueCreateRequest.DataValue.Relationships {
    public struct RuleSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ExperimentRuleSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterMatchmakingQueueCreateRequest.DataValue.Relationships.RuleSet {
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

extension GameCenterMatchmakingQueueCreateRequest.DataValue.Relationships.RuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}

extension GameCenterMatchmakingQueueCreateRequest.DataValue.Relationships.ExperimentRuleSet {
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

extension GameCenterMatchmakingQueueCreateRequest.DataValue.Relationships.ExperimentRuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}
