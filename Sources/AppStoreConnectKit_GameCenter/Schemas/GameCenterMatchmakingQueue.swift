import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueue: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingQueues

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingQueues,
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

extension GameCenterMatchmakingQueue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingQueues
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var classicMatchmakingBundleIds: [String]?

        public init(
            referenceName: String? = nil,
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
        public var ruleSet: RuleSet?

        public var experimentRuleSet: ExperimentRuleSet?

        public init(
            ruleSet: RuleSet? = nil,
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

extension GameCenterMatchmakingQueue.Relationships {
    public struct RuleSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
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

extension GameCenterMatchmakingQueue.Relationships.RuleSet {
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

extension GameCenterMatchmakingQueue.Relationships.RuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}

extension GameCenterMatchmakingQueue.Relationships.ExperimentRuleSet {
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

extension GameCenterMatchmakingQueue.Relationships.ExperimentRuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}
