import Foundation

public struct GameCenterLeaderboardSetRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardSetReleases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardSetReleases,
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

extension GameCenterLeaderboardSetRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetReleases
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

        public var gameCenterLeaderboardSet: GameCenterLeaderboardSet?

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterLeaderboardSet: GameCenterLeaderboardSet? = nil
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

extension GameCenterLeaderboardSetRelease.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetRelease.Relationships.GameCenterDetail {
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

extension GameCenterLeaderboardSetRelease.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterLeaderboardSetRelease.Relationships.GameCenterLeaderboardSet {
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

extension GameCenterLeaderboardSetRelease.Relationships.GameCenterLeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}
