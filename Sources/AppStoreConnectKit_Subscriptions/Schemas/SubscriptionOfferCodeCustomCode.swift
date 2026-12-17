import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionOfferCodeCustomCode: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionOfferCodeCustomCodes

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionOfferCodeCustomCodes,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension SubscriptionOfferCodeCustomCode {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodeCustomCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customCode: String?

        public var numberOfCodes: Int?

        public var createdDate: String?

        public var expirationDate: String?

        public var active: Bool?

        public init(
            customCode: String? = nil,
            numberOfCodes: Int? = nil,
            createdDate: String? = nil,
            expirationDate: String? = nil,
            active: Bool? = nil
        ) {
            self.customCode = customCode
            self.numberOfCodes = numberOfCodes
            self.createdDate = createdDate
            self.expirationDate = expirationDate
            self.active = active
        }

        private enum CodingKeys: String, CodingKey {
            case customCode
            case numberOfCodes
            case createdDate
            case expirationDate
            case active
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var offerCode: OfferCode?

        public init(offerCode: OfferCode? = nil) {
            self.offerCode = offerCode
        }

        private enum CodingKeys: String, CodingKey {
            case offerCode
        }
    }
}

extension SubscriptionOfferCodeCustomCode.Relationships {
    public struct OfferCode: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionOfferCodeCustomCode.Relationships.OfferCode {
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

extension SubscriptionOfferCodeCustomCode.Relationships.OfferCode.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodes
    }
}
