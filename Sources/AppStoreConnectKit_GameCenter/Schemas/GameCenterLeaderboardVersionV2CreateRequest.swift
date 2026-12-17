import Foundation

public struct GameCenterLeaderboardVersionV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardVersionV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardVersions,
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

extension GameCenterLeaderboardVersionV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var leaderboard: Leaderboard

        public init(leaderboard: Leaderboard) {
            self.leaderboard = leaderboard
        }

        private enum CodingKeys: String, CodingKey {
            case leaderboard
        }
    }
}

extension GameCenterLeaderboardVersionV2CreateRequest.DataValue.Relationships {
    public struct Leaderboard: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardVersionV2CreateRequest.DataValue.Relationships.Leaderboard {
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

extension GameCenterLeaderboardVersionV2CreateRequest.DataValue.Relationships.Leaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
