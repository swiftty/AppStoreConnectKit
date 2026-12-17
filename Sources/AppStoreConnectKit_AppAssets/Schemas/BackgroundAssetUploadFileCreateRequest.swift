import Foundation

public struct BackgroundAssetUploadFileCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BackgroundAssetUploadFileCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetUploadFiles

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .backgroundAssetUploadFiles,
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

extension BackgroundAssetUploadFileCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetUploadFiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var assetType: AssetType

        public var fileName: String

        public var fileSize: Int

        public init(
            assetType: AssetType,
            fileName: String,
            fileSize: Int
        ) {
            self.assetType = assetType
            self.fileName = fileName
            self.fileSize = fileSize
        }

        private enum CodingKeys: String, CodingKey {
            case assetType
            case fileName
            case fileSize
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var backgroundAssetVersion: BackgroundAssetVersion

        public init(backgroundAssetVersion: BackgroundAssetVersion) {
            self.backgroundAssetVersion = backgroundAssetVersion
        }

        private enum CodingKeys: String, CodingKey {
            case backgroundAssetVersion
        }
    }
}

extension BackgroundAssetUploadFileCreateRequest.DataValue.Attributes {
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

extension BackgroundAssetUploadFileCreateRequest.DataValue.Relationships {
    public struct BackgroundAssetVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BackgroundAssetUploadFileCreateRequest.DataValue.Relationships.BackgroundAssetVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetVersions

        public var id: String

        public init(
            type: `Type` = .backgroundAssetVersions,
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

extension BackgroundAssetUploadFileCreateRequest.DataValue.Relationships.BackgroundAssetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}
