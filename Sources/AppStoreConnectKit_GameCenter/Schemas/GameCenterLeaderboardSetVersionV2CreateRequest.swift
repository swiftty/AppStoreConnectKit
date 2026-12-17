import Foundation

public struct GameCenterLeaderboardSetVersionV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardSetVersionV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardSetVersions,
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

extension GameCenterLeaderboardSetVersionV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var leaderboardSet: LeaderboardSet

        public init(leaderboardSet: LeaderboardSet) {
            self.leaderboardSet = leaderboardSet
        }

        private enum CodingKeys: String, CodingKey {
            case leaderboardSet
        }
    }
}

extension GameCenterLeaderboardSetVersionV2CreateRequest.DataValue.Relationships {
    public struct LeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetVersionV2CreateRequest.DataValue.Relationships.LeaderboardSet {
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

extension GameCenterLeaderboardSetVersionV2CreateRequest.DataValue.Relationships.LeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}
