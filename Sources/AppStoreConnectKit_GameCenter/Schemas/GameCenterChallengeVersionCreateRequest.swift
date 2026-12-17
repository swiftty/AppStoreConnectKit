import Foundation

public struct GameCenterChallengeVersionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterChallengeVersionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterChallengeVersions,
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
}

extension GameCenterChallengeVersionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var challenge: Challenge

        public init(challenge: Challenge) {
            self.challenge = challenge
        }

        private enum CodingKeys: String, CodingKey {
            case challenge
        }
    }
}

extension GameCenterChallengeVersionCreateRequest.DataValue.Relationships {
    public struct Challenge: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterChallengeVersionCreateRequest.DataValue.Relationships.Challenge {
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

extension GameCenterChallengeVersionCreateRequest.DataValue.Relationships.Challenge.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallenges
    }
}
