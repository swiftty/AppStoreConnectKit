import Foundation

public struct InAppPurchaseLocalizationV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseLocalizationV2CreateRequest {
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

extension InAppPurchaseLocalizationV2CreateRequest.DataValue {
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
        public var version: Version

        public init(version: Version) {
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case version
        }
    }
}

extension InAppPurchaseLocalizationV2CreateRequest.DataValue.Relationships {
    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseLocalizationV2CreateRequest.DataValue.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseVersions

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseVersions,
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

extension InAppPurchaseLocalizationV2CreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseVersions
    }
}
