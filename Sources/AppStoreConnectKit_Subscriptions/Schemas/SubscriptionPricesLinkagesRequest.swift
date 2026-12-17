import Foundation

public struct SubscriptionPricesLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionPricesLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPrices

        public var id: String

        public init(
            type: `Type` = .subscriptionPrices,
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

extension SubscriptionPricesLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPrices
    }
}
