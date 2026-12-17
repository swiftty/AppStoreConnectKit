import Foundation

public struct AppScreenshotSet: Hashable, Codable, Sendable {
    public var type: `Type` = .appScreenshotSets

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appScreenshotSets,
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

extension AppScreenshotSet {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var screenshotDisplayType: ScreenshotDisplayType?

        public init(screenshotDisplayType: ScreenshotDisplayType? = nil) {
            self.screenshotDisplayType = screenshotDisplayType
        }

        private enum CodingKeys: String, CodingKey {
            case screenshotDisplayType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersionLocalization: AppStoreVersionLocalization?

        public var appCustomProductPageLocalization: AppCustomProductPageLocalization?

        public var appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization?

        public var appScreenshots: AppScreenshots?

        public init(
            appStoreVersionLocalization: AppStoreVersionLocalization? = nil,
            appCustomProductPageLocalization: AppCustomProductPageLocalization? = nil,
            appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization? = nil,
            appScreenshots: AppScreenshots? = nil
        ) {
            self.appStoreVersionLocalization = appStoreVersionLocalization
            self.appCustomProductPageLocalization = appCustomProductPageLocalization
            self.appStoreVersionExperimentTreatmentLocalization = appStoreVersionExperimentTreatmentLocalization
            self.appScreenshots = appScreenshots
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersionLocalization
            case appCustomProductPageLocalization
            case appStoreVersionExperimentTreatmentLocalization
            case appScreenshots
        }
    }
}

extension AppScreenshotSet.Relationships {
    public struct AppStoreVersionLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperimentTreatmentLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppScreenshots: Hashable, Codable, Sendable {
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

extension AppScreenshotSet.Relationships.AppStoreVersionLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionLocalizations

        public var id: String

        public init(
            type: `Type` = .appStoreVersionLocalizations,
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

extension AppScreenshotSet.Relationships.AppStoreVersionLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppScreenshotSet.Relationships.AppCustomProductPageLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageLocalizations

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageLocalizations,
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

extension AppScreenshotSet.Relationships.AppCustomProductPageLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}

extension AppScreenshotSet.Relationships.AppStoreVersionExperimentTreatmentLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatmentLocalizations

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperimentTreatmentLocalizations,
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

extension AppScreenshotSet.Relationships.AppStoreVersionExperimentTreatmentLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}

extension AppScreenshotSet.Relationships.AppScreenshots {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appScreenshots

        public var id: String

        public init(
            type: `Type` = .appScreenshots,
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

extension AppScreenshotSet.Relationships.AppScreenshots.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshots
    }
}
