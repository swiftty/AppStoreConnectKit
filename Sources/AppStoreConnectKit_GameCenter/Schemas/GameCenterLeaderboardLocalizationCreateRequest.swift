import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardLocalizations,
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

extension GameCenterLeaderboardLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String

        public var formatterOverride: GameCenterLeaderboardFormatter?

        public var formatterSuffix: String?

        public var formatterSuffixSingular: String?

        public var description: String?

        public init(
            locale: String,
            name: String,
            formatterOverride: GameCenterLeaderboardFormatter? = nil,
            formatterSuffix: String? = nil,
            formatterSuffixSingular: String? = nil,
            description: String? = nil
        ) {
            self.locale = locale
            self.name = name
            self.formatterOverride = formatterOverride
            self.formatterSuffix = formatterSuffix
            self.formatterSuffixSingular = formatterSuffixSingular
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case formatterOverride
            case formatterSuffix
            case formatterSuffixSingular
            case description
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterLeaderboard: GameCenterLeaderboard

        public init(gameCenterLeaderboard: GameCenterLeaderboard) {
            self.gameCenterLeaderboard = gameCenterLeaderboard
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboard
        }
    }
}

extension GameCenterLeaderboardLocalizationCreateRequest.DataValue.Relationships {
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

extension GameCenterLeaderboardLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboard {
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

extension GameCenterLeaderboardLocalizationCreateRequest.DataValue.Relationships.GameCenterLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
