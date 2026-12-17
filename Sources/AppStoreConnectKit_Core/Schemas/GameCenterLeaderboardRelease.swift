import Foundation

public struct GameCenterLeaderboardRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardReleases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardReleases,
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

extension GameCenterLeaderboardRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var live: Bool?

        public init(live: Bool? = nil) {
            self.live = live
        }

        private enum CodingKeys: String, CodingKey {
            case live
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterLeaderboard: GameCenterLeaderboard?

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterLeaderboard: GameCenterLeaderboard? = nil
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterLeaderboard = gameCenterLeaderboard
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterLeaderboard
        }
    }
}

extension GameCenterLeaderboardRelease.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardRelease.Relationships.GameCenterDetail {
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

extension GameCenterLeaderboardRelease.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterLeaderboardRelease.Relationships.GameCenterLeaderboard {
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

extension GameCenterLeaderboardRelease.Relationships.GameCenterLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
