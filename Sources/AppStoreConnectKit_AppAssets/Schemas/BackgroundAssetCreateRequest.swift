import Foundation

public struct BackgroundAssetCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BackgroundAssetCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssets

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .backgroundAssets,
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

extension BackgroundAssetCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var assetPackIdentifier: String

        public init(assetPackIdentifier: String) {
            self.assetPackIdentifier = assetPackIdentifier
        }

        private enum CodingKeys: String, CodingKey {
            case assetPackIdentifier
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension BackgroundAssetCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BackgroundAssetCreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension BackgroundAssetCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
