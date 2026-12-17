import Foundation

public struct AppScreenshot: Hashable, Codable, Sendable {
    public var type: `Type` = .appScreenshots

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appScreenshots,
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

extension AppScreenshot {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshots
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var sourceFileChecksum: String?

        public var imageAsset: ImageAsset?

        public var assetToken: String?

        public var assetType: String?

        public var uploadOperations: [UploadOperation]?

        public var assetDeliveryState: AppMediaAssetState?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            sourceFileChecksum: String? = nil,
            imageAsset: ImageAsset? = nil,
            assetToken: String? = nil,
            assetType: String? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.sourceFileChecksum = sourceFileChecksum
            self.imageAsset = imageAsset
            self.assetToken = assetToken
            self.assetType = assetType
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case sourceFileChecksum
            case imageAsset
            case assetToken
            case assetType
            case uploadOperations
            case assetDeliveryState
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appScreenshotSet: AppScreenshotSet?

        public init(appScreenshotSet: AppScreenshotSet? = nil) {
            self.appScreenshotSet = appScreenshotSet
        }

        private enum CodingKeys: String, CodingKey {
            case appScreenshotSet
        }
    }
}

extension AppScreenshot.Relationships {
    public struct AppScreenshotSet: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppScreenshot.Relationships.AppScreenshotSet {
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

extension AppScreenshot.Relationships.AppScreenshotSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }
}
