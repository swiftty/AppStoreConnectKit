import Foundation

public struct BuildUploadFileCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildUploadFileCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploadFiles

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .buildUploadFiles,
            attributes: Attributes,
            relationships: Relationships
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

extension BuildUploadFileCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploadFiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var assetType: AssetType

        public var fileName: String

        public var fileSize: Int

        public var uti: Uti

        public init(
            assetType: AssetType,
            fileName: String,
            fileSize: Int,
            uti: Uti
        ) {
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
            self.uti = uti
        }

        private enum CodingKeys: String, CodingKey {
            case assetType
            case fileName
            case fileSize
            case uti
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var buildUpload: BuildUpload

        public init(buildUpload: BuildUpload) {
            self.buildUpload = buildUpload
        }

        private enum CodingKeys: String, CodingKey {
            case buildUpload
        }
    }
}

extension BuildUploadFileCreateRequest.DataValue.Attributes {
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

extension BuildUploadFileCreateRequest.DataValue.Relationships {
    public struct BuildUpload: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BuildUploadFileCreateRequest.DataValue.Relationships.BuildUpload {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploads

        public var id: String

        public init(
            type: `Type` = .buildUploads,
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

extension BuildUploadFileCreateRequest.DataValue.Relationships.BuildUpload.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploads
    }
}
