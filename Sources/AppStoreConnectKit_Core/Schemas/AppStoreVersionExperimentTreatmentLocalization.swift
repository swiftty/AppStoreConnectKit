import Foundation

public struct AppStoreVersionExperimentTreatmentLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionExperimentTreatmentLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionExperimentTreatmentLocalizations,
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

extension AppStoreVersionExperimentTreatmentLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersionExperimentTreatment: AppStoreVersionExperimentTreatment?

        public var appScreenshotSets: AppScreenshotSets?

        public var appPreviewSets: AppPreviewSets?

        public var placements: Placements?

        public init(
            appStoreVersionExperimentTreatment: AppStoreVersionExperimentTreatment? = nil,
            appScreenshotSets: AppScreenshotSets? = nil,
            appPreviewSets: AppPreviewSets? = nil,
            placements: Placements? = nil
        ) {
            self.appStoreVersionExperimentTreatment = appStoreVersionExperimentTreatment
            self.appScreenshotSets = appScreenshotSets
            self.appPreviewSets = appPreviewSets
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersionExperimentTreatment
            case appScreenshotSets
            case appPreviewSets
            case placements
        }
    }
}

extension AppStoreVersionExperimentTreatmentLocalization.Relationships {
    public struct AppStoreVersionExperimentTreatment: Hashable, Codable, Sendable {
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

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.AppStoreVersionExperimentTreatment {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperimentTreatments,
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

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.AppStoreVersionExperimentTreatment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }
}

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.AppScreenshotSets {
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

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.AppScreenshotSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }
}

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.AppPreviewSets {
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

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.AppPreviewSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviewSets
    }
}

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.Placements {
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

extension AppStoreVersionExperimentTreatmentLocalization.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
