import Foundation
import AppStoreConnectKit_Core

public struct AppEventScreenshot: Hashable, Codable, Sendable {
    public var type: `Type` = .appEventScreenshots

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appEventScreenshots,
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

extension AppEventScreenshot {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventScreenshots
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var imageAsset: ImageAsset?

        public var assetToken: String?

        public var uploadOperations: [UploadOperation]?

        public var assetDeliveryState: AppMediaAssetState?

        public var appEventAssetType: AppEventAssetType?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            imageAsset: ImageAsset? = nil,
            assetToken: String? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil,
            appEventAssetType: AppEventAssetType? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.imageAsset = imageAsset
            self.assetToken = assetToken
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
            self.appEventAssetType = appEventAssetType
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case imageAsset
            case assetToken
            case uploadOperations
            case assetDeliveryState
            case appEventAssetType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appEventLocalization: AppEventLocalization?

        public init(appEventLocalization: AppEventLocalization? = nil) {
            self.appEventLocalization = appEventLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case appEventLocalization
        }
    }
}

extension AppEventScreenshot.Relationships {
    public struct AppEventLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppEventScreenshot.Relationships.AppEventLocalization {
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

extension AppEventScreenshot.Relationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}
