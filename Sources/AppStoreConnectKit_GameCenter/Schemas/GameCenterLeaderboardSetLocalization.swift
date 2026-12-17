import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardSetLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardSetLocalizations,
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

extension GameCenterLeaderboardSetLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var name: String?

        public init(
            locale: String? = nil,
            name: String? = nil
        ) {
            self.locale = locale
            self.name = name
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterLeaderboardSet: GameCenterLeaderboardSet?

        public var gameCenterLeaderboardSetImage: GameCenterLeaderboardSetImage?

        public init(
            gameCenterLeaderboardSet: GameCenterLeaderboardSet? = nil,
            gameCenterLeaderboardSetImage: GameCenterLeaderboardSetImage? = nil
        ) {
            self.gameCenterLeaderboardSet = gameCenterLeaderboardSet
            self.gameCenterLeaderboardSetImage = gameCenterLeaderboardSetImage
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboardSet
            case gameCenterLeaderboardSetImage
        }
    }
}

extension GameCenterLeaderboardSetLocalization.Relationships {
    public struct GameCenterLeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboardSetImage: Hashable, Codable, Sendable {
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

extension GameCenterLeaderboardSetLocalization.Relationships.GameCenterLeaderboardSet {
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

extension GameCenterLeaderboardSetLocalization.Relationships.GameCenterLeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterLeaderboardSetLocalization.Relationships.GameCenterLeaderboardSetImage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetImages

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSetImages,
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

extension GameCenterLeaderboardSetLocalization.Relationships.GameCenterLeaderboardSetImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetImages
    }
}
