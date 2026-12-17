import Foundation

public struct GameCenterLeaderboardSetVersionV2InlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardSetVersions

    public var id: String?

    public var relationships: Relationships?

    public init(
        type: `Type` = .gameCenterLeaderboardSetVersions,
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

extension GameCenterLeaderboardSetVersionV2InlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var leaderboardSet: LeaderboardSet?

        public init(leaderboardSet: LeaderboardSet? = nil) {
            self.leaderboardSet = leaderboardSet
        }

        private enum CodingKeys: String, CodingKey {
            case leaderboardSet
        }
    }
}

extension GameCenterLeaderboardSetVersionV2InlineCreate.Relationships {
    public struct LeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetVersionV2InlineCreate.Relationships.LeaderboardSet {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSets

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSets,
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

extension GameCenterLeaderboardSetVersionV2InlineCreate.Relationships.LeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}
