import Foundation

public struct SubscriptionRetentionMessageOffersLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionRetentionMessageOffersLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionOffers

        public var id: String

        public init(
            type: `Type` = .retentionOffers,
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

extension SubscriptionRetentionMessageOffersLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }
}
