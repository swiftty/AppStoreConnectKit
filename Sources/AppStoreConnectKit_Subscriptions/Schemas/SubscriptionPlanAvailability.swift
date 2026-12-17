import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPlanAvailability: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPlanAvailabilities

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionPlanAvailabilities,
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

extension SubscriptionPlanAvailability {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPlanAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var availableInNewTerritories: Bool?

        public var planType: SubscriptionPlanType?

        public init(
            availableInNewTerritories: Bool? = nil,
            planType: SubscriptionPlanType? = nil
        ) {
            self.availableInNewTerritories = availableInNewTerritories
            self.planType = planType
        }

        private enum CodingKeys: String, CodingKey {
            case availableInNewTerritories
            case planType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var availableTerritories: AvailableTerritories?

        public init(availableTerritories: AvailableTerritories? = nil) {
            self.availableTerritories = availableTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case availableTerritories
        }
    }
}

extension SubscriptionPlanAvailability.Relationships {
    public struct AvailableTerritories: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension SubscriptionPlanAvailability.Relationships.AvailableTerritories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension SubscriptionPlanAvailability.Relationships.AvailableTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
