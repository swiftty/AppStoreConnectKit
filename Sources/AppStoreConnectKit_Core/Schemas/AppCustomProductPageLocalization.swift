import Foundation

public struct AppCustomProductPageLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .appCustomProductPageLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appCustomProductPageLocalizations,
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

extension AppCustomProductPageLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var promotionalText: String?

        public init(
            locale: String? = nil,
            promotionalText: String? = nil
        ) {
            self.locale = locale
            self.promotionalText = promotionalText
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case promotionalText
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appCustomProductPageVersion: AppCustomProductPageVersion?

        public var appScreenshotSets: AppScreenshotSets?

        public var appPreviewSets: AppPreviewSets?

        public var searchKeywords: SearchKeywords?

        public var placements: Placements?

        public init(
            appCustomProductPageVersion: AppCustomProductPageVersion? = nil,
            appScreenshotSets: AppScreenshotSets? = nil,
            appPreviewSets: AppPreviewSets? = nil,
            searchKeywords: SearchKeywords? = nil,
            placements: Placements? = nil
        ) {
            self.appCustomProductPageVersion = appCustomProductPageVersion
            self.appScreenshotSets = appScreenshotSets
            self.appPreviewSets = appPreviewSets
            self.searchKeywords = searchKeywords
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appCustomProductPageVersion
            case appScreenshotSets
            case appPreviewSets
            case searchKeywords
            case placements
        }
    }
}

extension AppCustomProductPageLocalization.Relationships {
    public struct AppCustomProductPageVersion: Hashable, Codable, Sendable {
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

extension AppCustomProductPageLocalization.Relationships.AppCustomProductPageVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageVersions

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageVersions,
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

extension AppCustomProductPageLocalization.Relationships.AppCustomProductPageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}

extension AppCustomProductPageLocalization.Relationships.AppScreenshotSets {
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

extension AppCustomProductPageLocalization.Relationships.AppScreenshotSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }
}

extension AppCustomProductPageLocalization.Relationships.AppPreviewSets {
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

extension AppCustomProductPageLocalization.Relationships.AppPreviewSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviewSets
    }
}

extension AppCustomProductPageLocalization.Relationships.SearchKeywords {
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

extension AppCustomProductPageLocalization.Relationships.SearchKeywords.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appKeywords
    }
}

extension AppCustomProductPageLocalization.Relationships.Placements {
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

extension AppCustomProductPageLocalization.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
