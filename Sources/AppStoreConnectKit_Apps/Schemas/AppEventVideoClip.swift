import Foundation
import AppStoreConnectKit_Core

public struct AppEventVideoClip: Hashable, Codable, Sendable {
    public var type: `Type` = .appEventVideoClips

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appEventVideoClips,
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

extension AppEventVideoClip {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventVideoClips
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var previewFrameTimeCode: String?

        public var videoUrl: String?

        public var previewFrameImage: PreviewFrameImage?

        @available(*, deprecated)
        public var previewImage: ImageAsset?

        public var uploadOperations: [UploadOperation]?

        @available(*, deprecated)
        public var assetDeliveryState: AppMediaAssetState?

        public var videoDeliveryState: AppMediaVideoState?

        public var appEventAssetType: AppEventAssetType?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            previewFrameTimeCode: String? = nil,
            videoUrl: String? = nil,
            previewFrameImage: PreviewFrameImage? = nil,
            previewImage: ImageAsset? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil,
            videoDeliveryState: AppMediaVideoState? = nil,
            appEventAssetType: AppEventAssetType? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.previewFrameTimeCode = previewFrameTimeCode
            self.videoUrl = videoUrl
            self.previewFrameImage = previewFrameImage
            self.previewImage = previewImage
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
            self.videoDeliveryState = videoDeliveryState
            self.appEventAssetType = appEventAssetType
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case previewFrameTimeCode
            case videoUrl
            case previewFrameImage
            case previewImage
            case uploadOperations
            case assetDeliveryState
            case videoDeliveryState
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

extension AppEventVideoClip.Relationships {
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

extension AppEventVideoClip.Relationships.AppEventLocalization {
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

extension AppEventVideoClip.Relationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}
