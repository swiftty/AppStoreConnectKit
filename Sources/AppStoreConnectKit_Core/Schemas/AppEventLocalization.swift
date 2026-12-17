import Foundation

public struct AppEventLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .appEventLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appEventLocalizations,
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

extension AppEventLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var name: String?

        public var shortDescription: String?

        public var longDescription: String?

        public init(
            locale: String? = nil,
            name: String? = nil,
            shortDescription: String? = nil,
            longDescription: String? = nil
        ) {
            self.locale = locale
            self.name = name
            self.shortDescription = shortDescription
            self.longDescription = longDescription
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case shortDescription
            case longDescription
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appEvent: AppEvent?

        public var appEventScreenshots: AppEventScreenshots?

        public var appEventVideoClips: AppEventVideoClips?

        public var placements: Placements?

        public init(
            appEvent: AppEvent? = nil,
            appEventScreenshots: AppEventScreenshots? = nil,
            appEventVideoClips: AppEventVideoClips? = nil,
            placements: Placements? = nil
        ) {
            self.appEvent = appEvent
            self.appEventScreenshots = appEventScreenshots
            self.appEventVideoClips = appEventVideoClips
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appEvent
            case appEventScreenshots
            case appEventVideoClips
            case placements
        }
    }
}

extension AppEventLocalization.Relationships {
    public struct AppEvent: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppEventScreenshots: Hashable, Codable, Sendable {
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

    public struct AppEventVideoClips: Hashable, Codable, Sendable {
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

    public struct Placements: Hashable, Codable, Sendable {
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
}

extension AppEventLocalization.Relationships.AppEvent {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEvents

        public var id: String

        public init(
            type: `Type` = .appEvents,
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

extension AppEventLocalization.Relationships.AppEvent.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension AppEventLocalization.Relationships.AppEventScreenshots {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventScreenshots

        public var id: String

        public init(
            type: `Type` = .appEventScreenshots,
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

extension AppEventLocalization.Relationships.AppEventScreenshots.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventScreenshots
    }
}

extension AppEventLocalization.Relationships.AppEventVideoClips {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventVideoClips

        public var id: String

        public init(
            type: `Type` = .appEventVideoClips,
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

extension AppEventLocalization.Relationships.AppEventVideoClips.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventVideoClips
    }
}

extension AppEventLocalization.Relationships.Placements {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryPlacements,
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

extension AppEventLocalization.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
