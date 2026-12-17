import Foundation

public struct GameCenterLeaderboardVersionV2InlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardVersions

    public var id: String?

    public var relationships: Relationships?

    public init(
        type: `Type` = .gameCenterLeaderboardVersions,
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

extension GameCenterLeaderboardVersionV2InlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var leaderboard: Leaderboard?

        public init(leaderboard: Leaderboard? = nil) {
            self.leaderboard = leaderboard
        }

        private enum CodingKeys: String, CodingKey {
            case leaderboard
        }
    }
}

extension GameCenterLeaderboardVersionV2InlineCreate.Relationships {
    public struct Leaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardVersionV2InlineCreate.Relationships.Leaderboard {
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

extension GameCenterLeaderboardVersionV2InlineCreate.Relationships.Leaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
