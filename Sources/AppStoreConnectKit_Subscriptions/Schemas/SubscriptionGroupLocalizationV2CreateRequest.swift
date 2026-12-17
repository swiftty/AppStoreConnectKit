import Foundation

public struct SubscriptionGroupLocalizationV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionGroupLocalizationV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionGroupLocalizations,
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

extension SubscriptionGroupLocalizationV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var customAppName: String?

        public var locale: String

        public init(
            name: String,
            customAppName: String? = nil,
            locale: String
        ) {
            self.name = name
            self.customAppName = customAppName
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customAppName
            case locale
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

extension SubscriptionGroupLocalizationV2CreateRequest.DataValue.Relationships {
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

extension SubscriptionGroupLocalizationV2CreateRequest.DataValue.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupVersions

        public var id: String

        public init(
            type: `Type` = .subscriptionGroupVersions,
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

extension SubscriptionGroupLocalizationV2CreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }
}
