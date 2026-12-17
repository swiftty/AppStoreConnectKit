import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupLocalizationV2: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionGroupLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionGroupLocalizations,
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

extension SubscriptionGroupLocalizationV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var customAppName: String?

        public var locale: String?

        public init(
            name: String? = nil,
            customAppName: String? = nil,
            locale: String? = nil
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
        public var version: Version?

        public init(version: Version? = nil) {
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case version
        }
    }
}

extension SubscriptionGroupLocalizationV2.Relationships {
    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionGroupLocalizationV2.Relationships.Version {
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

extension SubscriptionGroupLocalizationV2.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }
}
