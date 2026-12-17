import Foundation

public struct BackgroundAssetVersionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BackgroundAssetVersionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .backgroundAssetVersions,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension BackgroundAssetVersionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var backgroundAsset: BackgroundAsset

        public init(backgroundAsset: BackgroundAsset) {
            self.backgroundAsset = backgroundAsset
        }

        private enum CodingKeys: String, CodingKey {
            case backgroundAsset
        }
    }
}

extension BackgroundAssetVersionCreateRequest.DataValue.Relationships {
    public struct BackgroundAsset: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BackgroundAssetVersionCreateRequest.DataValue.Relationships.BackgroundAsset {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssets

        public var id: String

        public init(
            type: `Type` = .backgroundAssets,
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

extension BackgroundAssetVersionCreateRequest.DataValue.Relationships.BackgroundAsset.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssets
    }
}
