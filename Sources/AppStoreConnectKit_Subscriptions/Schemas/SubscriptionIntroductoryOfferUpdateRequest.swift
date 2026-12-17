import Foundation

public struct SubscriptionIntroductoryOfferUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionIntroductoryOfferUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionIntroductoryOffers

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionIntroductoryOffers,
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

extension SubscriptionIntroductoryOfferUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionIntroductoryOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var endDate: String?

        public init(endDate: String? = nil) {
            self.endDate = endDate
        }

        private enum CodingKeys: String, CodingKey {
            case endDate
        }
    }
}
