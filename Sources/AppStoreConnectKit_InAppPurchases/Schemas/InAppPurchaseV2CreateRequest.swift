import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchases,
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

extension InAppPurchaseV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var productId: String

        public var inAppPurchaseType: InAppPurchaseType

        public var reviewNote: String?

        public var familySharable: Bool?

        public init(
            name: String,
            productId: String,
            inAppPurchaseType: InAppPurchaseType,
            reviewNote: String? = nil,
            familySharable: Bool? = nil
        ) {
            self.name = name
            self.productId = productId
            self.inAppPurchaseType = inAppPurchaseType
            self.reviewNote = reviewNote
            self.familySharable = familySharable
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case productId
            case inAppPurchaseType
            case reviewNote
            case familySharable
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension InAppPurchaseV2CreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseV2CreateRequest.DataValue.Relationships.App {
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

extension InAppPurchaseV2CreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
