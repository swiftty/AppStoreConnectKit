import Foundation

public struct GameCenterLeaderboardSetLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardSetLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardSetLocalizations,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension GameCenterLeaderboardSetLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String

        public init(
            locale: String,
            name: String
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
        public var gameCenterLeaderboardSet: GameCenterLeaderboardSet

        public init(gameCenterLeaderboardSet: GameCenterLeaderboardSet) {
            self.gameCenterLeaderboardSet = gameCenterLeaderboardSet
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboardSet
        }
    }
}

extension GameCenterLeaderboardSetLocalizationCreateRequest.DataValue.Relationships {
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

extension GameCenterLeaderboardSetLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboardSet {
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

extension GameCenterLeaderboardSetLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}
