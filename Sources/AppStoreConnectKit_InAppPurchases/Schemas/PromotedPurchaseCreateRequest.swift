import Foundation

public struct PromotedPurchaseCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension PromotedPurchaseCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .promotedPurchases

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .promotedPurchases,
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

extension PromotedPurchaseCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var visibleForAllUsers: Bool

        public var enabled: Bool?

        public init(
            visibleForAllUsers: Bool,
            enabled: Bool? = nil
        ) {
            self.visibleForAllUsers = visibleForAllUsers
            self.enabled = enabled
        }

        private enum CodingKeys: String, CodingKey {
            case visibleForAllUsers
            case enabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var inAppPurchaseV2: InAppPurchaseV2?

        public var subscription: Subscription?

        public init(
            app: App,
            inAppPurchaseV2: InAppPurchaseV2? = nil,
            subscription: Subscription? = nil
        ) {
            self.app = app
            self.inAppPurchaseV2 = inAppPurchaseV2
            self.subscription = subscription
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case inAppPurchaseV2
            case subscription
        }
    }
}

extension PromotedPurchaseCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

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

extension PromotedPurchaseCreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension PromotedPurchaseCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension PromotedPurchaseCreateRequest.DataValue.Relationships.InAppPurchaseV2 {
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

extension PromotedPurchaseCreateRequest.DataValue.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension PromotedPurchaseCreateRequest.DataValue.Relationships.Subscription {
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

extension PromotedPurchaseCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}
