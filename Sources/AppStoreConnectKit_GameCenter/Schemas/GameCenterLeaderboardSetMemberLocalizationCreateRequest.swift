import Foundation

public struct GameCenterLeaderboardSetMemberLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetMemberLocalizations

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardSetMemberLocalizations,
            attributes: Attributes? = nil,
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

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest.DataValue {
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
        public var gameCenterLeaderboardSet: GameCenterLeaderboardSet

        public var gameCenterLeaderboard: GameCenterLeaderboard

        public init(
            gameCenterLeaderboardSet: GameCenterLeaderboardSet,
            gameCenterLeaderboard: GameCenterLeaderboard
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

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest.DataValue.Relationships {
    public struct GameCenterLeaderboardSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboard: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboardSet {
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

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboardSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboard {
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

extension GameCenterLeaderboardSetMemberLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
