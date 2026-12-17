import Foundation

public struct AppPreview: Hashable, Codable, Sendable {
    public var type: `Type` = .appPreviews

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appPreviews,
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

extension AppPreview {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviews
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var sourceFileChecksum: String?

        public var previewFrameTimeCode: String?

        public var mimeType: String?

        public var videoUrl: String?

        public var previewFrameImage: PreviewFrameImage?

        @available(*, deprecated)
        public var previewImage: ImageAsset?

        public var uploadOperations: [UploadOperation]?

        @available(*, deprecated)
        public var assetDeliveryState: AppMediaAssetState?

        public var videoDeliveryState: AppMediaVideoState?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            sourceFileChecksum: String? = nil,
            previewFrameTimeCode: String? = nil,
            mimeType: String? = nil,
            videoUrl: String? = nil,
            previewFrameImage: PreviewFrameImage? = nil,
            previewImage: ImageAsset? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil,
            videoDeliveryState: AppMediaVideoState? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.sourceFileChecksum = sourceFileChecksum
            self.previewFrameTimeCode = previewFrameTimeCode
            self.mimeType = mimeType
            self.videoUrl = videoUrl
            self.previewFrameImage = previewFrameImage
            self.previewImage = previewImage
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
            self.videoDeliveryState = videoDeliveryState
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case sourceFileChecksum
            case previewFrameTimeCode
            case mimeType
            case videoUrl
            case previewFrameImage
            case previewImage
            case uploadOperations
            case assetDeliveryState
            case videoDeliveryState
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appPreviewSet: AppPreviewSet?

        public init(appPreviewSet: AppPreviewSet? = nil) {
            self.appPreviewSet = appPreviewSet
        }

        private enum CodingKeys: String, CodingKey {
            case appPreviewSet
        }
    }
}

extension AppPreview.Relationships {
    public struct AppPreviewSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppPreview.Relationships.AppPreviewSet {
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

extension AppPreview.Relationships.AppPreviewSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviewSets
    }
}
