import Foundation

public struct MarketplaceSearchDetailUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension MarketplaceSearchDetailUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .marketplaceSearchDetails

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .marketplaceSearchDetails,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension MarketplaceSearchDetailUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case marketplaceSearchDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var catalogUrl: URL?

        public init(catalogUrl: URL? = nil) {
            self.catalogUrl = catalogUrl
        }

        private enum CodingKeys: String, CodingKey {
            case catalogUrl
        }
    }
}
