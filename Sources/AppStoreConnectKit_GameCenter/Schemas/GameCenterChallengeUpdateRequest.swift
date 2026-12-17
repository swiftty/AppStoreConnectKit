import Foundation

public struct GameCenterChallengeUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterChallengeUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallenges

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .gameCenterChallenges,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }
}

extension GameCenterChallengeUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallenges
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var archived: Bool?

        public var repeatable: Bool?

        public init(
            referenceName: String? = nil,
            archived: Bool? = nil,
            repeatable: Bool? = nil
        ) {
            self.referenceName = referenceName
            self.archived = archived
            self.repeatable = repeatable
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case archived
            case repeatable
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var leaderboard: Leaderboard?

        public var leaderboardV2: LeaderboardV2?

        public init(
            leaderboard: Leaderboard? = nil,
            leaderboardV2: LeaderboardV2? = nil
        ) {
            self.leaderboard = leaderboard
            self.leaderboardV2 = leaderboardV2
        }

        private enum CodingKeys: String, CodingKey {
            case leaderboard
            case leaderboardV2
        }
    }
}

extension GameCenterChallengeUpdateRequest.DataValue.Relationships {
    public struct Leaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct LeaderboardV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterChallengeUpdateRequest.DataValue.Relationships.Leaderboard {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterChallengeUpdateRequest.DataValue.Relationships.Leaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterChallengeUpdateRequest.DataValue.Relationships.LeaderboardV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterChallengeUpdateRequest.DataValue.Relationships.LeaderboardV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
