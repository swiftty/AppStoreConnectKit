import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardLocalizationV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardLocalizationV2CreateRequest {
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

extension GameCenterLeaderboardLocalizationV2CreateRequest.DataValue {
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
        public var version: Version

        public init(version: Version) {
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case version
        }
    }
}

extension GameCenterLeaderboardLocalizationV2CreateRequest.DataValue.Relationships {
    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardLocalizationV2CreateRequest.DataValue.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardVersions,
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

extension GameCenterLeaderboardLocalizationV2CreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }
}
