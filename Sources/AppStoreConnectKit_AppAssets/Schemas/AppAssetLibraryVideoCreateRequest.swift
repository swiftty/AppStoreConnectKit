import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryVideoCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppAssetLibraryVideoCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryVideos

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appAssetLibraryVideos,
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

extension AppAssetLibraryVideoCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var category: AppAssetLibraryAssetCategory

        public var fileName: String

        public var fileSize: Int

        public var previewFrameTimeCode: String?

        public var referenceName: String?

        public init(
            category: AppAssetLibraryAssetCategory,
            fileName: String,
            fileSize: Int,
            previewFrameTimeCode: String? = nil,
            referenceName: String? = nil
        ) {
            self.category = category
            self.fileName = fileName
            self.fileSize = fileSize
            self.previewFrameTimeCode = previewFrameTimeCode
            self.referenceName = referenceName
        }

        private enum CodingKeys: String, CodingKey {
            case category
            case fileName
            case fileSize
            case previewFrameTimeCode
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

extension AppAssetLibraryVideoCreateRequest.DataValue.Relationships {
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

extension AppAssetLibraryVideoCreateRequest.DataValue.Relationships.AssetLibrary {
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

extension AppAssetLibraryVideoCreateRequest.DataValue.Relationships.AssetLibrary.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraries
    }
}

extension AppAssetLibraryVideoCreateRequest.DataValue.Relationships.Placements {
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

extension AppAssetLibraryVideoCreateRequest.DataValue.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
