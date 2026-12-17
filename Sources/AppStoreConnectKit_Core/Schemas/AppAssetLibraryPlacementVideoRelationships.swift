import Foundation

public struct AppAssetLibraryPlacementVideoRelationships: Hashable, Codable, Sendable {
    public var appEventLocalization: AppEventLocalization?

    public var appStoreVersionLocalization: AppStoreVersionLocalization?

    public var appCustomProductPageLocalization: AppCustomProductPageLocalization?

    public var appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization?

    public var retentionMessageVersion: RetentionMessageVersion?

    public var video: Video?

    public init(
        appEventLocalization: AppEventLocalization? = nil,
        appStoreVersionLocalization: AppStoreVersionLocalization? = nil,
        appCustomProductPageLocalization: AppCustomProductPageLocalization? = nil,
        appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization? = nil,
        retentionMessageVersion: RetentionMessageVersion? = nil,
        video: Video? = nil
    ) {
        self.appEventLocalization = appEventLocalization
        self.appStoreVersionLocalization = appStoreVersionLocalization
        self.appCustomProductPageLocalization = appCustomProductPageLocalization
        self.appStoreVersionExperimentTreatmentLocalization = appStoreVersionExperimentTreatmentLocalization
        self.retentionMessageVersion = retentionMessageVersion
        self.video = video
    }

    private enum CodingKeys: String, CodingKey {
        case appEventLocalization
        case appStoreVersionLocalization
        case appCustomProductPageLocalization
        case appStoreVersionExperimentTreatmentLocalization
        case retentionMessageVersion
        case video
    }
}

extension AppAssetLibraryPlacementVideoRelationships {
    public struct AppEventLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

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

    public struct RetentionMessageVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Video: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppAssetLibraryPlacementVideoRelationships.AppEventLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventLocalizations

        public var id: String

        public init(
            type: `Type` = .appEventLocalizations,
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

extension AppAssetLibraryPlacementVideoRelationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}

extension AppAssetLibraryPlacementVideoRelationships.AppStoreVersionLocalization {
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

extension AppAssetLibraryPlacementVideoRelationships.AppStoreVersionLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppAssetLibraryPlacementVideoRelationships.AppCustomProductPageLocalization {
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

extension AppAssetLibraryPlacementVideoRelationships.AppCustomProductPageLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}

extension AppAssetLibraryPlacementVideoRelationships.AppStoreVersionExperimentTreatmentLocalization {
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

extension AppAssetLibraryPlacementVideoRelationships.AppStoreVersionExperimentTreatmentLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}

extension AppAssetLibraryPlacementVideoRelationships.RetentionMessageVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageVersions

        public var id: String

        public init(
            type: `Type` = .retentionMessageVersions,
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

extension AppAssetLibraryPlacementVideoRelationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}

extension AppAssetLibraryPlacementVideoRelationships.Video {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryVideos

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryVideos,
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

extension AppAssetLibraryPlacementVideoRelationships.Video.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }
}
