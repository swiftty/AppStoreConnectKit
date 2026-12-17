import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetMemberLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardSetMemberLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardSetMemberLocalizations,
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

extension GameCenterLeaderboardSetMemberLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetMemberLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var locale: String?

        public init(
            name: String? = nil,
            locale: String? = nil
        ) {
            self.name = name
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterLeaderboardSet: GameCenterLeaderboardSet?

        public var gameCenterLeaderboard: GameCenterLeaderboard?

        public init(
            gameCenterLeaderboardSet: GameCenterLeaderboardSet? = nil,
            gameCenterLeaderboard: GameCenterLeaderboard? = nil
        ) {
            self.gameCenterLeaderboardSet = gameCenterLeaderboardSet
            self.gameCenterLeaderboard = gameCenterLeaderboard
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboardSet
            case gameCenterLeaderboard
        }
    }
}

extension GameCenterLeaderboardSetMemberLocalization.Relationships {
    public struct GameCenterLeaderboardSet: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct GameCenterLeaderboard: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension GameCenterLeaderboardSetMemberLocalization.Relationships.GameCenterLeaderboardSet {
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

extension GameCenterLeaderboardSetMemberLocalization.Relationships.GameCenterLeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterLeaderboardSetMemberLocalization.Relationships.GameCenterLeaderboard {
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

extension GameCenterLeaderboardSetMemberLocalization.Relationships.GameCenterLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
