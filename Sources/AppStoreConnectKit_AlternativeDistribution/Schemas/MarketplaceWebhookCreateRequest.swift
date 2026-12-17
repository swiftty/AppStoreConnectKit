import Foundation

public struct MarketplaceWebhookCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension MarketplaceWebhookCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .marketplaceWebhooks

        public var attributes: Attributes

        public init(
            type: `Type` = .marketplaceWebhooks,
            attributes: Attributes
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension MarketplaceWebhookCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case marketplaceWebhooks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var endpointUrl: URL

        public var secret: String

        public init(
            endpointUrl: URL,
            secret: String
        ) {
            self.endpointUrl = endpointUrl
            self.secret = secret
        }

        private enum CodingKeys: String, CodingKey {
            case endpointUrl
            case secret
        }
    }
}
