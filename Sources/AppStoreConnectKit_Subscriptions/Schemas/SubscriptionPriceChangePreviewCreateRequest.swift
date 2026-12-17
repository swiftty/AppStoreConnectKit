import Foundation

public struct SubscriptionPriceChangePreviewCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionPriceChangePreviewCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPriceChangePreviews

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionPriceChangePreviews,
            attributes: Attributes? = nil,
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

extension SubscriptionPriceChangePreviewCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceChangePreviews
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var proposedChanges: [ProposedChanges]?

        public init(proposedChanges: [ProposedChanges]? = nil) {
            self.proposedChanges = proposedChanges
        }

        private enum CodingKeys: String, CodingKey {
            case proposedChanges
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription

        public init(subscription: Subscription) {
            self.subscription = subscription
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
        }
    }
}

extension SubscriptionPriceChangePreviewCreateRequest.DataValue.Attributes {
    public struct ProposedChanges: Hashable, Codable, Sendable {
        public var territoryId: String?

        public var startDate: String?

        public var basePricePointId: String?

        public var additionalPriceTiers: [ProposedSubscriptionPriceTier]?

        public init(
            territoryId: String? = nil,
            startDate: String? = nil,
            basePricePointId: String? = nil,
            additionalPriceTiers: [ProposedSubscriptionPriceTier]? = nil
        ) {
            self.territoryId = territoryId
            self.startDate = startDate
            self.basePricePointId = basePricePointId
            self.additionalPriceTiers = additionalPriceTiers
        }

        private enum CodingKeys: String, CodingKey {
            case territoryId
            case startDate
            case basePricePointId
            case additionalPriceTiers
        }
    }
}

extension SubscriptionPriceChangePreviewCreateRequest.DataValue.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPriceChangePreviewCreateRequest.DataValue.Relationships.Subscription {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptions

        public var id: String

        public init(
            type: `Type` = .subscriptions,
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

extension SubscriptionPriceChangePreviewCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}
