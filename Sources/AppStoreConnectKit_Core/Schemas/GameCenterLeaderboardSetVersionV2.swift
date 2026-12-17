import Foundation

public struct GameCenterLeaderboardSetVersionV2: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardSetVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardSetVersions,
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

extension GameCenterLeaderboardSetVersionV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: Int?

        public var state: GameCenterVersionState?

        public init(
            version: Int? = nil,
            state: GameCenterVersionState? = nil
        ) {
            self.version = version
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var leaderboardSet: LeaderboardSet?

        public var localizations: Localizations?

        public init(
            leaderboardSet: LeaderboardSet? = nil,
            localizations: Localizations? = nil
        ) {
            self.leaderboardSet = leaderboardSet
            self.localizations = localizations
        }

        private enum CodingKeys: String, CodingKey {
            case leaderboardSet
            case localizations
        }
    }
}

extension GameCenterLeaderboardSetVersionV2.Relationships {
    public struct LeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Localizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension GameCenterLeaderboardSetVersionV2.Relationships.LeaderboardSet {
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

extension GameCenterLeaderboardSetVersionV2.Relationships.LeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterLeaderboardSetVersionV2.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSetLocalizations,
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

extension GameCenterLeaderboardSetVersionV2.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetLocalizations
    }
}
