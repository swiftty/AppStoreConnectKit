import Foundation

public struct GameCenterAchievement: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAchievements

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterAchievements,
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

extension GameCenterAchievement {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var vendorIdentifier: String?

        public var points: Int?

        public var showBeforeEarned: Bool?

        public var repeatable: Bool?

        public var archived: Bool?

        public var activityProperties: StringToStringMap?

        public init(
            referenceName: String? = nil,
            vendorIdentifier: String? = nil,
            points: Int? = nil,
            showBeforeEarned: Bool? = nil,
            repeatable: Bool? = nil,
            archived: Bool? = nil,
            activityProperties: StringToStringMap? = nil
        ) {
            self.referenceName = referenceName
            self.vendorIdentifier = vendorIdentifier
            self.points = points
            self.showBeforeEarned = showBeforeEarned
            self.repeatable = repeatable
            self.archived = archived
            self.activityProperties = activityProperties
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case vendorIdentifier
            case points
            case showBeforeEarned
            case repeatable
            case archived
            case activityProperties
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterGroup: GameCenterGroup?

        @available(*, deprecated)
        public var groupAchievement: GroupAchievement?

        public var localizations: Localizations?

        public var releases: Releases?

        public var activity: Activity?

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterGroup: GameCenterGroup? = nil,
            groupAchievement: GroupAchievement? = nil,
            localizations: Localizations? = nil,
            releases: Releases? = nil,
            activity: Activity? = nil
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterGroup = gameCenterGroup
            self.groupAchievement = groupAchievement
            self.localizations = localizations
            self.releases = releases
            self.activity = activity
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterGroup
            case groupAchievement
            case localizations
            case releases
            case activity
        }
    }
}

extension GameCenterAchievement.Relationships {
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

    public struct GroupAchievement: Hashable, Codable, Sendable {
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

    public struct Releases: Hashable, Codable, Sendable {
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

    public struct Activity: Hashable, Codable, Sendable {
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

extension GameCenterAchievement.Relationships.GameCenterDetail {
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

extension GameCenterAchievement.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterAchievement.Relationships.GameCenterGroup {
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

extension GameCenterAchievement.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterAchievement.Relationships.GroupAchievement {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievements

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievements,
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

extension GameCenterAchievement.Relationships.GroupAchievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterAchievement.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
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

extension GameCenterAchievement.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }
}

extension GameCenterAchievement.Relationships.Releases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementReleases,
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

extension GameCenterAchievement.Relationships.Releases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementReleases
    }
}

extension GameCenterAchievement.Relationships.Activity {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivities

        public var id: String

        public init(
            type: `Type` = .gameCenterActivities,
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

extension GameCenterAchievement.Relationships.Activity.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}
