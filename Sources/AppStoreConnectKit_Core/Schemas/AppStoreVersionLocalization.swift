import Foundation

public struct AppStoreVersionLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionLocalizations,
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

extension AppStoreVersionLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var description: String?

        public var locale: String?

        public var keywords: String?

        public var marketingUrl: URL?

        public var promotionalText: String?

        public var supportUrl: URL?

        public var whatsNew: String?

        public init(
            description: String? = nil,
            locale: String? = nil,
            keywords: String? = nil,
            marketingUrl: URL? = nil,
            promotionalText: String? = nil,
            supportUrl: URL? = nil,
            whatsNew: String? = nil
        ) {
            self.description = description
            self.locale = locale
            self.keywords = keywords
            self.marketingUrl = marketingUrl
            self.promotionalText = promotionalText
            self.supportUrl = supportUrl
            self.whatsNew = whatsNew
        }

        private enum CodingKeys: String, CodingKey {
            case description
            case locale
            case keywords
            case marketingUrl
            case promotionalText
            case supportUrl
            case whatsNew
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersion: AppStoreVersion?

        public var appScreenshotSets: AppScreenshotSets?

        public var appPreviewSets: AppPreviewSets?

        public var searchKeywords: SearchKeywords?

        public var placements: Placements?

        public init(
            appStoreVersion: AppStoreVersion? = nil,
            appScreenshotSets: AppScreenshotSets? = nil,
            appPreviewSets: AppPreviewSets? = nil,
            searchKeywords: SearchKeywords? = nil,
            placements: Placements? = nil
        ) {
            self.appStoreVersion = appStoreVersion
            self.appScreenshotSets = appScreenshotSets
            self.appPreviewSets = appPreviewSets
            self.searchKeywords = searchKeywords
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersion
            case appScreenshotSets
            case appPreviewSets
            case searchKeywords
            case placements
        }
    }
}

extension AppStoreVersionLocalization.Relationships {
    public struct AppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppScreenshotSets: Hashable, Codable, Sendable {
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

    public struct AppPreviewSets: Hashable, Codable, Sendable {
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

    public struct SearchKeywords: Hashable, Codable, Sendable {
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

extension AppStoreVersionLocalization.Relationships.AppStoreVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppStoreVersionLocalization.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppStoreVersionLocalization.Relationships.AppScreenshotSets {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appScreenshotSets

        public var id: String

        public init(
            type: `Type` = .appScreenshotSets,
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

extension AppStoreVersionLocalization.Relationships.AppScreenshotSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }
}

extension AppStoreVersionLocalization.Relationships.AppPreviewSets {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPreviewSets

        public var id: String

        public init(
            type: `Type` = .appPreviewSets,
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

extension AppStoreVersionLocalization.Relationships.AppPreviewSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviewSets
    }
}

extension AppStoreVersionLocalization.Relationships.SearchKeywords {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appKeywords

        public var id: String

        public init(
            type: `Type` = .appKeywords,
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

extension AppStoreVersionLocalization.Relationships.SearchKeywords.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appKeywords
    }
}

extension AppStoreVersionLocalization.Relationships.Placements {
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

extension AppStoreVersionLocalization.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
