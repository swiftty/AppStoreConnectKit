import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRuleSetTestCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [Included]?

    public init(
        data: DataValue,
        included: [Included]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension GameCenterMatchmakingRuleSetTestCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingRuleSetTests

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterMatchmakingRuleSetTests,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }

    public enum Included: Hashable, Codable, Sendable {
        case gameCenterMatchmakingTestPlayerPropertyInlineCreate(GameCenterMatchmakingTestPlayerPropertyInlineCreate)

        case gameCenterMatchmakingTestRequestInlineCreate(GameCenterMatchmakingTestRequestInlineCreate)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterMatchmakingTestPlayerPropertyInlineCreate(try GameCenterMatchmakingTestPlayerPropertyInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterMatchmakingTestRequestInlineCreate(try GameCenterMatchmakingTestRequestInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterMatchmakingTestPlayerPropertyInlineCreate(let value):
                try value.encode(to: encoder)
            case .gameCenterMatchmakingTestRequestInlineCreate(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension GameCenterMatchmakingRuleSetTestCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSetTests
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var matchmakingRuleSet: MatchmakingRuleSet

        public var matchmakingRequests: MatchmakingRequests

        public init(
            matchmakingRuleSet: MatchmakingRuleSet,
            matchmakingRequests: MatchmakingRequests
        ) {
            self.matchmakingRuleSet = matchmakingRuleSet
            self.matchmakingRequests = matchmakingRequests
        }

        private enum CodingKeys: String, CodingKey {
            case matchmakingRuleSet
            case matchmakingRequests
        }
    }
}

extension GameCenterMatchmakingRuleSetTestCreateRequest.DataValue.Relationships {
    public struct MatchmakingRuleSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct MatchmakingRequests: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterMatchmakingRuleSetTestCreateRequest.DataValue.Relationships.MatchmakingRuleSet {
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

extension GameCenterMatchmakingRuleSetTestCreateRequest.DataValue.Relationships.MatchmakingRuleSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSets
    }
}

extension GameCenterMatchmakingRuleSetTestCreateRequest.DataValue.Relationships.MatchmakingRequests {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingTestRequests

        public var id: String

        public init(
            type: `Type` = .gameCenterMatchmakingTestRequests,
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

extension GameCenterMatchmakingRuleSetTestCreateRequest.DataValue.Relationships.MatchmakingRequests.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTestRequests
    }
}
