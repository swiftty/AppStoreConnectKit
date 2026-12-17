import Foundation

public struct RetentionOfferUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension RetentionOfferUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionOffers

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .retentionOffers,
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

extension RetentionOfferUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customerEligibilityPaidSubscriptionDurationInMonths: Int?

        public var customerEligibilityWaitBetweenOffersInMonths: Int?

        public init(
            customerEligibilityPaidSubscriptionDurationInMonths: Int? = nil,
            customerEligibilityWaitBetweenOffersInMonths: Int? = nil
        ) {
            self.customerEligibilityPaidSubscriptionDurationInMonths = customerEligibilityPaidSubscriptionDurationInMonths
            self.customerEligibilityWaitBetweenOffersInMonths = customerEligibilityWaitBetweenOffersInMonths
        }

        private enum CodingKeys: String, CodingKey {
            case customerEligibilityPaidSubscriptionDurationInMonths
            case customerEligibilityWaitBetweenOffersInMonths
        }
    }
}
