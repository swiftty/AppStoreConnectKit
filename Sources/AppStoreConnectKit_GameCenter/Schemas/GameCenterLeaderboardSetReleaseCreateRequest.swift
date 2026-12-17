import Foundation

public struct GameCenterLeaderboardSetReleaseCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardSetReleaseCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetReleases

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardSetReleases,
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

extension GameCenterLeaderboardSetReleaseCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetReleases
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail

        public var gameCenterLeaderboardSet: GameCenterLeaderboardSet

        public init(
            gameCenterDetail: GameCenterDetail,
            gameCenterLeaderboardSet: GameCenterLeaderboardSet
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterLeaderboardSet = gameCenterLeaderboardSet
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterLeaderboardSet
        }
    }
}

extension GameCenterLeaderboardSetReleaseCreateRequest.DataValue.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetReleaseCreateRequest.DataValue.Relationships.GameCenterDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetails

        public var id: String

        public init(
            type: `Type` = .gameCenterDetails,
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

extension GameCenterLeaderboardSetReleaseCreateRequest.DataValue.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterLeaderboardSetReleaseCreateRequest.DataValue.Relationships.GameCenterLeaderboardSet {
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

extension GameCenterLeaderboardSetReleaseCreateRequest.DataValue.Relationships.GameCenterLeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}
