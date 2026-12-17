import Foundation

public struct MarketplaceWebhookUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension MarketplaceWebhookUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .marketplaceWebhooks

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .marketplaceWebhooks,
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

extension MarketplaceWebhookUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case marketplaceWebhooks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var endpointUrl: URL?

        public var secret: String?

        public init(
            endpointUrl: URL? = nil,
            secret: String? = nil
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
