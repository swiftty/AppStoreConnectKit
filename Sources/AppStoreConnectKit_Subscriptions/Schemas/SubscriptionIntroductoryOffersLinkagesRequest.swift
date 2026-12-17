import Foundation

public struct SubscriptionIntroductoryOffersLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionIntroductoryOffersLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionIntroductoryOffers

        public var id: String

        public init(
            type: `Type` = .subscriptionIntroductoryOffers,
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

extension SubscriptionIntroductoryOffersLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionIntroductoryOffers
    }
}
