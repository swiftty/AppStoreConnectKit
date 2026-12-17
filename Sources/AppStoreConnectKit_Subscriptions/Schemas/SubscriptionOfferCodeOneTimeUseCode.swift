import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionOfferCodeOneTimeUseCode: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionOfferCodeOneTimeUseCodes

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionOfferCodeOneTimeUseCodes,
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

extension SubscriptionOfferCodeOneTimeUseCode {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodeOneTimeUseCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var numberOfCodes: Int?

        public var createdDate: String?

        public var expirationDate: String?

        public var active: Bool?

        public var environment: OfferCodeEnvironment?

        public init(
            numberOfCodes: Int? = nil,
            createdDate: String? = nil,
            expirationDate: String? = nil,
            active: Bool? = nil,
            environment: OfferCodeEnvironment? = nil
        ) {
            self.numberOfCodes = numberOfCodes
            self.createdDate = createdDate
            self.expirationDate = expirationDate
            self.active = active
            self.environment = environment
        }

        private enum CodingKeys: String, CodingKey {
            case numberOfCodes
            case createdDate
            case expirationDate
            case active
            case environment
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var offerCode: OfferCode?

        public var values: Values?

        public init(
            offerCode: OfferCode? = nil,
            values: Values? = nil
        ) {
            self.offerCode = offerCode
            self.values = values
        }

        private enum CodingKeys: String, CodingKey {
            case offerCode
            case values
        }
    }
}

extension SubscriptionOfferCodeOneTimeUseCode.Relationships {
    public struct OfferCode: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Values: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension SubscriptionOfferCodeOneTimeUseCode.Relationships.OfferCode {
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

extension SubscriptionOfferCodeOneTimeUseCode.Relationships.OfferCode.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodes
    }
}
