import Foundation

public struct SubscriptionOfferCodePriceInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionOfferCodePrices

    public var id: String?

    public var relationships: Relationships?

    public init(
        type: `Type` = .subscriptionOfferCodePrices,
        id: String? = nil,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
    }
}

extension SubscriptionOfferCodePriceInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodePrices
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public var subscriptionPricePoint: SubscriptionPricePoint?

        public init(
            territory: Territory? = nil,
            subscriptionPricePoint: SubscriptionPricePoint? = nil
        ) {
            self.territory = territory
            self.subscriptionPricePoint = subscriptionPricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case territory
            case subscriptionPricePoint
        }
    }
}

extension SubscriptionOfferCodePriceInlineCreate.Relationships {
    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SubscriptionPricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionOfferCodePriceInlineCreate.Relationships.Territory {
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

extension SubscriptionOfferCodePriceInlineCreate.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionOfferCodePriceInlineCreate.Relationships.SubscriptionPricePoint {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPricePoints

        public var id: String

        public init(
            type: `Type` = .subscriptionPricePoints,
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

extension SubscriptionOfferCodePriceInlineCreate.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
