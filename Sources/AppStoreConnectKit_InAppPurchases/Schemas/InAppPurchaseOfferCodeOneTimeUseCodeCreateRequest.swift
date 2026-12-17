import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodeOneTimeUseCodeCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseOfferCodeOneTimeUseCodeCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodeOneTimeUseCodes

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseOfferCodeOneTimeUseCodes,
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

extension InAppPurchaseOfferCodeOneTimeUseCodeCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeOneTimeUseCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var numberOfCodes: Int

        public var expirationDate: String

        public var environment: OfferCodeEnvironment?

        public init(
            numberOfCodes: Int,
            expirationDate: String,
            environment: OfferCodeEnvironment? = nil
        ) {
            self.numberOfCodes = numberOfCodes
            self.expirationDate = expirationDate
            self.environment = environment
        }

        private enum CodingKeys: String, CodingKey {
            case numberOfCodes
            case expirationDate
            case environment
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

extension InAppPurchaseOfferCodeOneTimeUseCodeCreateRequest.DataValue.Relationships {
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

extension InAppPurchaseOfferCodeOneTimeUseCodeCreateRequest.DataValue.Relationships.OfferCode {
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

extension InAppPurchaseOfferCodeOneTimeUseCodeCreateRequest.DataValue.Relationships.OfferCode.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodes
    }
}
