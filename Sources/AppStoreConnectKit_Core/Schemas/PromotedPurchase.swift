import Foundation

public struct PromotedPurchase: Hashable, Codable, Sendable {
    public var type: `Type` = .promotedPurchases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .promotedPurchases,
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

extension PromotedPurchase {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var visibleForAllUsers: Bool?

        public var enabled: Bool?

        public var state: State?

        public init(
            visibleForAllUsers: Bool? = nil,
            enabled: Bool? = nil,
            state: State? = nil
        ) {
            self.visibleForAllUsers = visibleForAllUsers
            self.enabled = enabled
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case visibleForAllUsers
            case enabled
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseV2: InAppPurchaseV2?

        public var subscription: Subscription?

        public init(
            inAppPurchaseV2: InAppPurchaseV2? = nil,
            subscription: Subscription? = nil
        ) {
            self.inAppPurchaseV2 = inAppPurchaseV2
            self.subscription = subscription
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseV2
            case subscription
        }
    }
}

extension PromotedPurchase.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension PromotedPurchase.Relationships {
    public struct InAppPurchaseV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension PromotedPurchase.Relationships.InAppPurchaseV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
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

extension PromotedPurchase.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension PromotedPurchase.Relationships.Subscription {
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

extension PromotedPurchase.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}
