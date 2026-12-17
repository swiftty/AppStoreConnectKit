import Foundation

public struct AppAssetLibraryPlacementImageRelationships: Hashable, Codable, Sendable {
    public var appEventLocalization: AppEventLocalization?

    public var appStoreVersionLocalization: AppStoreVersionLocalization?

    public var appCustomProductPageLocalization: AppCustomProductPageLocalization?

    public var appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization?

    public var retentionMessageVersion: RetentionMessageVersion?

    public var image: Image?

    public init(
        appEventLocalization: AppEventLocalization? = nil,
        appStoreVersionLocalization: AppStoreVersionLocalization? = nil,
        appCustomProductPageLocalization: AppCustomProductPageLocalization? = nil,
        appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization? = nil,
        retentionMessageVersion: RetentionMessageVersion? = nil,
        image: Image? = nil
    ) {
        self.appEventLocalization = appEventLocalization
        self.appStoreVersionLocalization = appStoreVersionLocalization
        self.appCustomProductPageLocalization = appCustomProductPageLocalization
        self.appStoreVersionExperimentTreatmentLocalization = appStoreVersionExperimentTreatmentLocalization
        self.retentionMessageVersion = retentionMessageVersion
        self.image = image
    }

    private enum CodingKeys: String, CodingKey {
        case appEventLocalization
        case appStoreVersionLocalization
        case appCustomProductPageLocalization
        case appStoreVersionExperimentTreatmentLocalization
        case retentionMessageVersion
        case image
    }
}

extension AppAssetLibraryPlacementImageRelationships {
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

    public struct Image: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppAssetLibraryPlacementImageRelationships.AppEventLocalization {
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

extension AppAssetLibraryPlacementImageRelationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}

extension AppAssetLibraryPlacementImageRelationships.AppStoreVersionLocalization {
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

extension AppAssetLibraryPlacementImageRelationships.AppStoreVersionLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppAssetLibraryPlacementImageRelationships.AppCustomProductPageLocalization {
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

extension AppAssetLibraryPlacementImageRelationships.AppCustomProductPageLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}

extension AppAssetLibraryPlacementImageRelationships.AppStoreVersionExperimentTreatmentLocalization {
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

extension AppAssetLibraryPlacementImageRelationships.AppStoreVersionExperimentTreatmentLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}

extension AppAssetLibraryPlacementImageRelationships.RetentionMessageVersion {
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

extension AppAssetLibraryPlacementImageRelationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}

extension AppAssetLibraryPlacementImageRelationships.Image {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryImages

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryImages,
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

extension AppAssetLibraryPlacementImageRelationships.Image.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }
}
