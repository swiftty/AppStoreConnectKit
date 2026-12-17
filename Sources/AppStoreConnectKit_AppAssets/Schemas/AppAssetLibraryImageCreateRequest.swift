import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppAssetLibraryImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryImages

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appAssetLibraryImages,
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

extension AppAssetLibraryImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var category: AppAssetLibraryAssetCategory

        public var fileName: String

        public var fileSize: Int

        public var referenceName: String?

        public init(
            category: AppAssetLibraryAssetCategory,
            fileName: String,
            fileSize: Int,
            referenceName: String? = nil
        ) {
            self.category = category
            self.fileName = fileName
            self.fileSize = fileSize
            self.referenceName = referenceName
        }

        private enum CodingKeys: String, CodingKey {
            case category
            case fileName
            case fileSize
            case referenceName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var assetLibrary: AssetLibrary

        public var placements: Placements?

        public init(
            assetLibrary: AssetLibrary,
            placements: Placements? = nil
        ) {
            self.assetLibrary = assetLibrary
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case assetLibrary
            case placements
        }
    }
}

extension AppAssetLibraryImageCreateRequest.DataValue.Relationships {
    public struct AssetLibrary: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Placements: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppAssetLibraryImageCreateRequest.DataValue.Relationships.AssetLibrary {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraries

        public var id: String

        public init(
            type: `Type` = .appAssetLibraries,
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

extension AppAssetLibraryImageCreateRequest.DataValue.Relationships.AssetLibrary.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraries
    }
}

extension AppAssetLibraryImageCreateRequest.DataValue.Relationships.Placements {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryPlacements,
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

extension AppAssetLibraryImageCreateRequest.DataValue.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
