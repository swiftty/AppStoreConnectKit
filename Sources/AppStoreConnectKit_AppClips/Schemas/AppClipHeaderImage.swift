import Foundation
import AppStoreConnectKit_Core

public struct AppClipHeaderImage: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipHeaderImages

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClipHeaderImages,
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

extension AppClipHeaderImage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipHeaderImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var sourceFileChecksum: String?

        public var imageAsset: ImageAsset?

        public var uploadOperations: [UploadOperation]?

        public var assetDeliveryState: AppMediaAssetState?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            sourceFileChecksum: String? = nil,
            imageAsset: ImageAsset? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.sourceFileChecksum = sourceFileChecksum
            self.imageAsset = imageAsset
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case sourceFileChecksum
            case imageAsset
            case uploadOperations
            case assetDeliveryState
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClipDefaultExperienceLocalization: AppClipDefaultExperienceLocalization?

        public init(appClipDefaultExperienceLocalization: AppClipDefaultExperienceLocalization? = nil) {
            self.appClipDefaultExperienceLocalization = appClipDefaultExperienceLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDefaultExperienceLocalization
        }
    }
}

extension AppClipHeaderImage.Relationships {
    public struct AppClipDefaultExperienceLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipHeaderImage.Relationships.AppClipDefaultExperienceLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperienceLocalizations

        public var id: String

        public init(
            type: `Type` = .appClipDefaultExperienceLocalizations,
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

extension AppClipHeaderImage.Relationships.AppClipDefaultExperienceLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperienceLocalizations
    }
}
