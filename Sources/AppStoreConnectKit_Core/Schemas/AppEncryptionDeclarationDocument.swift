import Foundation

public struct AppEncryptionDeclarationDocument: Hashable, Codable, Sendable {
    public var type: `Type` = .appEncryptionDeclarationDocuments

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appEncryptionDeclarationDocuments,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension AppEncryptionDeclarationDocument {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarationDocuments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var assetToken: String?

        public var downloadUrl: URL?

        public var sourceFileChecksum: String?

        public var uploadOperations: [UploadOperation]?

        public var assetDeliveryState: AppMediaAssetState?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            assetToken: String? = nil,
            downloadUrl: URL? = nil,
            sourceFileChecksum: String? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.assetToken = assetToken
            self.downloadUrl = downloadUrl
            self.sourceFileChecksum = sourceFileChecksum
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case assetToken
            case downloadUrl
            case sourceFileChecksum
            case uploadOperations
            case assetDeliveryState
        }
    }
}
