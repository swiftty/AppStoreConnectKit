import Foundation

public struct GameCenterChallengeVersionInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterChallengeVersions

    public var id: String?

    public var relationships: Relationships?

    public init(
        type: `Type` = .gameCenterChallengeVersions,
        id: String? = nil,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
    }
}

extension GameCenterChallengeVersionInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var challenge: Challenge?

        public init(challenge: Challenge? = nil) {
            self.challenge = challenge
        }

        private enum CodingKeys: String, CodingKey {
            case challenge
        }
    }
}

extension GameCenterChallengeVersionInlineCreate.Relationships {
    public struct Challenge: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterChallengeVersionInlineCreate.Relationships.Challenge {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallenges

        public var id: String

        public init(
            type: `Type` = .gameCenterChallenges,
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

extension GameCenterChallengeVersionInlineCreate.Relationships.Challenge.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallenges
    }
}
