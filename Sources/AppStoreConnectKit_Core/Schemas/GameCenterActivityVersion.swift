import Foundation

public struct GameCenterActivityVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterActivityVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterActivityVersions,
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

extension GameCenterActivityVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: Int?

        public var state: GameCenterVersionState?

        public var fallbackUrl: String?

        public init(
            version: Int? = nil,
            state: GameCenterVersionState? = nil,
            fallbackUrl: String? = nil
        ) {
            self.version = version
            self.state = state
            self.fallbackUrl = fallbackUrl
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case state
            case fallbackUrl
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var activity: Activity?

        public var localizations: Localizations?

        public var defaultImage: DefaultImage?

        public var releases: Releases?

        public init(
            activity: Activity? = nil,
            localizations: Localizations? = nil,
            defaultImage: DefaultImage? = nil,
            releases: Releases? = nil
        ) {
            self.activity = activity
            self.localizations = localizations
            self.defaultImage = defaultImage
            self.releases = releases
        }

        private enum CodingKeys: String, CodingKey {
            case activity
            case localizations
            case defaultImage
            case releases
        }
    }
}

extension GameCenterActivityVersion.Relationships {
    public struct Activity: Hashable, Codable, Sendable {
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

    public struct DefaultImage: Hashable, Codable, Sendable {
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

    public struct Releases: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }
}

extension GameCenterActivityVersion.Relationships.Activity {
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

extension GameCenterActivityVersion.Relationships.Activity.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}

extension GameCenterActivityVersion.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterActivityLocalizations,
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

extension GameCenterActivityVersion.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityLocalizations
    }
}

extension GameCenterActivityVersion.Relationships.DefaultImage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityImages

        public var id: String

        public init(
            type: `Type` = .gameCenterActivityImages,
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

extension GameCenterActivityVersion.Relationships.DefaultImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityImages
    }
}

extension GameCenterActivityVersion.Relationships.Releases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityVersionReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterActivityVersionReleases,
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

extension GameCenterActivityVersion.Relationships.Releases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersionReleases
    }
}
