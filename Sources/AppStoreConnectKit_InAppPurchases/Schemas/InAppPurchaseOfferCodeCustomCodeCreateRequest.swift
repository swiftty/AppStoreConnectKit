import Foundation

public struct InAppPurchaseOfferCodeCustomCodeCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseOfferCodeCustomCodeCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodeCustomCodes

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseOfferCodeCustomCodes,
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

extension InAppPurchaseOfferCodeCustomCodeCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeCustomCodes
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

extension InAppPurchaseOfferCodeCustomCodeCreateRequest.DataValue.Relationships {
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

extension InAppPurchaseOfferCodeCustomCodeCreateRequest.DataValue.Relationships.OfferCode {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodes

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseOfferCodes,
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

extension InAppPurchaseOfferCodeCustomCodeCreateRequest.DataValue.Relationships.OfferCode.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodes
    }
}
