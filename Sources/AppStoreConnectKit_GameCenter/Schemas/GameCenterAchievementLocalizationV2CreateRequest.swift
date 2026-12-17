import Foundation

public struct GameCenterAchievementLocalizationV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementLocalizationV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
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

extension GameCenterAchievementLocalizationV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String

        public var beforeEarnedDescription: String

        public var afterEarnedDescription: String

        public init(
            locale: String,
            name: String,
            beforeEarnedDescription: String,
            afterEarnedDescription: String
        ) {
            self.locale = locale
            self.name = name
            self.beforeEarnedDescription = beforeEarnedDescription
            self.afterEarnedDescription = afterEarnedDescription
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case beforeEarnedDescription
            case afterEarnedDescription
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

extension GameCenterAchievementLocalizationV2CreateRequest.DataValue.Relationships {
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

extension GameCenterAchievementLocalizationV2CreateRequest.DataValue.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementVersions,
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

extension GameCenterAchievementLocalizationV2CreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }
}
