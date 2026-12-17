import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryPlacementCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppAssetLibraryPlacementCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .appAssetLibraryPlacements,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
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

extension AppAssetLibraryPlacementCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var placementType: AppAssetLibraryPlacementType?

        public var placementGroup: String?

        public init(
            placementType: AppAssetLibraryPlacementType? = nil,
            placementGroup: String? = nil
        ) {
            self.placementType = placementType
            self.placementGroup = placementGroup
        }

        private enum CodingKeys: String, CodingKey {
            case placementType
            case placementGroup
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var image: Image?

        public var video: Video?

        public var appEventLocalization: AppEventLocalization?

        public var appStoreVersionLocalization: AppStoreVersionLocalization?

        public var appCustomProductPageLocalization: AppCustomProductPageLocalization?

        public var appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization?

        public var retentionMessageVersion: RetentionMessageVersion?

        public init(
            image: Image? = nil,
            video: Video? = nil,
            appEventLocalization: AppEventLocalization? = nil,
            appStoreVersionLocalization: AppStoreVersionLocalization? = nil,
            appCustomProductPageLocalization: AppCustomProductPageLocalization? = nil,
            appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization? = nil,
            retentionMessageVersion: RetentionMessageVersion? = nil
        ) {
            self.image = image
            self.video = video
            self.appEventLocalization = appEventLocalization
            self.appStoreVersionLocalization = appStoreVersionLocalization
            self.appCustomProductPageLocalization = appCustomProductPageLocalization
            self.appStoreVersionExperimentTreatmentLocalization = appStoreVersionExperimentTreatmentLocalization
            self.retentionMessageVersion = retentionMessageVersion
        }

        private enum CodingKeys: String, CodingKey {
            case image
            case video
            case appEventLocalization
            case appStoreVersionLocalization
            case appCustomProductPageLocalization
            case appStoreVersionExperimentTreatmentLocalization
            case retentionMessageVersion
        }
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships {
    public struct Image: Hashable, Codable, Sendable {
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
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.Image {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.Image.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.Video {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.Video.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppEventLocalization {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppStoreVersionLocalization {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppStoreVersionLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppCustomProductPageLocalization {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppCustomProductPageLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatmentLocalization {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatmentLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.RetentionMessageVersion {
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

extension AppAssetLibraryPlacementCreateRequest.DataValue.Relationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}
