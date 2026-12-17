import Foundation
import AppStoreConnectKit_Core

public struct BuildUploadFile: Hashable, Codable, Sendable {
    public var type: `Type` = .buildUploadFiles

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildUploadFiles,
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

extension BuildUploadFile {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploadFiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var assetDeliveryState: AppMediaAssetState?

        public var assetToken: String?

        public var assetType: AssetType?

        public var fileName: String?

        public var fileSize: Int?

        public var sourceFileChecksums: Checksums?

        public var uploadOperations: [DeliveryFileUploadOperation]?

        public var uti: Uti?

        public init(
            assetDeliveryState: AppMediaAssetState? = nil,
            assetToken: String? = nil,
            assetType: AssetType? = nil,
            fileName: String? = nil,
            fileSize: Int? = nil,
            sourceFileChecksums: Checksums? = nil,
            uploadOperations: [DeliveryFileUploadOperation]? = nil,
            uti: Uti? = nil
        ) {
            self.assetDeliveryState = assetDeliveryState
            self.assetToken = assetToken
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
            self.sourceFileChecksums = sourceFileChecksums
            self.uploadOperations = uploadOperations
            self.uti = uti
        }

        private enum CodingKeys: String, CodingKey {
            case assetDeliveryState
            case assetToken
            case assetType
            case fileName
            case fileSize
            case sourceFileChecksums
            case uploadOperations
            case uti
        }
    }
}

extension BuildUploadFile.Attributes {
    public struct AssetType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var asset: Self { Self(rawValue: "ASSET") }
        public static var assetDescription: Self { Self(rawValue: "ASSET_DESCRIPTION") }
        public static var assetSpi: Self { Self(rawValue: "ASSET_SPI") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Uti: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var comAppleBinaryPropertyList: Self { Self(rawValue: "com.apple.binary-property-list") }
        public static var comAppleIpa: Self { Self(rawValue: "com.apple.ipa") }
        public static var comApplePkg: Self { Self(rawValue: "com.apple.pkg") }
        public static var comAppleXmlPropertyList: Self { Self(rawValue: "com.apple.xml-property-list") }
        public static var comPkwareZipArchive: Self { Self(rawValue: "com.pkware.zip-archive") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
