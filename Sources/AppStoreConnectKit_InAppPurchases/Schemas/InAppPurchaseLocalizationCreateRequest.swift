import Foundation

public struct InAppPurchaseLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseLocalizations,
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

extension InAppPurchaseLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var locale: String

        public var description: String?

        public init(
            name: String,
            locale: String,
            description: String? = nil
        ) {
            self.name = name
            self.locale = locale
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case locale
            case description
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseV2: InAppPurchaseV2

        public init(inAppPurchaseV2: InAppPurchaseV2) {
            self.inAppPurchaseV2 = inAppPurchaseV2
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseV2
        }
    }
}

extension InAppPurchaseLocalizationCreateRequest.DataValue.Relationships {
    public struct InAppPurchaseV2: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseLocalizationCreateRequest.DataValue.Relationships.InAppPurchaseV2 {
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

extension InAppPurchaseLocalizationCreateRequest.DataValue.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}
