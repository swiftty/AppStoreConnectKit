import Foundation

public struct MarketplaceSearchDetailCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension MarketplaceSearchDetailCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .marketplaceSearchDetails

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .marketplaceSearchDetails,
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

extension MarketplaceSearchDetailCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case marketplaceSearchDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var catalogUrl: URL

        public init(catalogUrl: URL) {
            self.catalogUrl = catalogUrl
        }

        private enum CodingKeys: String, CodingKey {
            case catalogUrl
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

extension MarketplaceSearchDetailCreateRequest.DataValue.Relationships {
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

extension MarketplaceSearchDetailCreateRequest.DataValue.Relationships.App {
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

extension MarketplaceSearchDetailCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
