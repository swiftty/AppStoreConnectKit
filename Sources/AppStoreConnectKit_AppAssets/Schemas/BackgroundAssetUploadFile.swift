import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetUploadFile: Hashable, Codable, Sendable {
    public var type: `Type` = .backgroundAssetUploadFiles

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .backgroundAssetUploadFiles,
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

extension BackgroundAssetUploadFile {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetUploadFiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var assetDeliveryState: AppMediaAssetState?

        public var assetToken: String?

        public var assetType: AssetType?

        public var fileName: String?

        public var fileSize: Int?

        @available(*, deprecated)
        public var sourceFileChecksum: String?

        public var sourceFileChecksums: Checksums?

        public var uploadOperations: [DeliveryFileUploadOperation]?

        public init(
            assetDeliveryState: AppMediaAssetState? = nil,
            assetToken: String? = nil,
            assetType: AssetType? = nil,
            fileName: String? = nil,
            fileSize: Int? = nil,
            sourceFileChecksum: String? = nil,
            sourceFileChecksums: Checksums? = nil,
            uploadOperations: [DeliveryFileUploadOperation]? = nil
        ) {
            self.assetDeliveryState = assetDeliveryState
            self.assetToken = assetToken
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
            self.sourceFileChecksum = sourceFileChecksum
            self.sourceFileChecksums = sourceFileChecksums
            self.uploadOperations = uploadOperations
        }

        private enum CodingKeys: String, CodingKey {
            case assetDeliveryState
            case assetToken
            case assetType
            case fileName
            case fileSize
            case sourceFileChecksum
            case sourceFileChecksums
            case uploadOperations
        }
    }
}

extension BackgroundAssetUploadFile.Attributes {
    public struct AssetType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var asset: Self { Self(rawValue: "ASSET") }
        public static var manifest: Self { Self(rawValue: "MANIFEST") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
