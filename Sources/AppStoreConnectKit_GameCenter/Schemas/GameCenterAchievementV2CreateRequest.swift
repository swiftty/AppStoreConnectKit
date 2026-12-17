import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [GameCenterAchievementVersionV2InlineCreate]?

    public init(
        data: DataValue,
        included: [GameCenterAchievementVersionV2InlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension GameCenterAchievementV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievements

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterAchievements,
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

extension GameCenterAchievementV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var vendorIdentifier: String

        public var points: Int

        public var showBeforeEarned: Bool

        public var repeatable: Bool

        public var activityProperties: StringToStringMap?

        public init(
            referenceName: String,
            vendorIdentifier: String,
            points: Int,
            showBeforeEarned: Bool,
            repeatable: Bool,
            activityProperties: StringToStringMap? = nil
        ) {
            self.referenceName = referenceName
            self.vendorIdentifier = vendorIdentifier
            self.points = points
            self.showBeforeEarned = showBeforeEarned
            self.repeatable = repeatable
            self.activityProperties = activityProperties
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case vendorIdentifier
            case points
            case showBeforeEarned
            case repeatable
            case activityProperties
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterGroup: GameCenterGroup?

        public var versions: Versions

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterGroup: GameCenterGroup? = nil,
            versions: Versions
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterGroup = gameCenterGroup
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterGroup
            case versions
        }
    }
}

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterGroup: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Versions: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships.GameCenterDetail {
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

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships.GameCenterGroup {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterGroups

        public var id: String

        public init(
            type: `Type` = .gameCenterGroups,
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

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships.Versions {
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

extension GameCenterAchievementV2CreateRequest.DataValue.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }
}
