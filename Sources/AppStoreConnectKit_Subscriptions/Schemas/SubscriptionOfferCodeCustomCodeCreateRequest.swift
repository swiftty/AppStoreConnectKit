import Foundation

public struct SubscriptionOfferCodeCustomCodeCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionOfferCodeCustomCodeCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodeCustomCodes

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionOfferCodeCustomCodes,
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

extension SubscriptionOfferCodeCustomCodeCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodeCustomCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customCode: String

        public var numberOfCodes: Int

        public var expirationDate: String?

        public init(
            customCode: String,
            numberOfCodes: Int,
            expirationDate: String? = nil
        ) {
            self.customCode = customCode
            self.numberOfCodes = numberOfCodes
            self.expirationDate = expirationDate
        }

        private enum CodingKeys: String, CodingKey {
            case customCode
            case numberOfCodes
            case expirationDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var offerCode: OfferCode

        public init(offerCode: OfferCode) {
            self.offerCode = offerCode
        }

        private enum CodingKeys: String, CodingKey {
            case offerCode
        }
    }
}

extension SubscriptionOfferCodeCustomCodeCreateRequest.DataValue.Relationships {
    public struct OfferCode: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionOfferCodeCustomCodeCreateRequest.DataValue.Relationships.OfferCode {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodes

        public var id: String

        public init(
            type: `Type` = .subscriptionOfferCodes,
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

extension SubscriptionOfferCodeCustomCodeCreateRequest.DataValue.Relationships.OfferCode.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodes
    }
}
