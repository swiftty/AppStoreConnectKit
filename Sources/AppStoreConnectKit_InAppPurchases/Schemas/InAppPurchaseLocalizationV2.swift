import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseLocalizationV2: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchaseLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchaseLocalizations,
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

extension InAppPurchaseLocalizationV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var locale: String?

        public var description: String?

        public init(
            name: String? = nil,
            locale: String? = nil,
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
        public var version: Version?

        public init(version: Version? = nil) {
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case version
        }
    }
}

extension InAppPurchaseLocalizationV2.Relationships {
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

extension InAppPurchaseLocalizationV2.Relationships.Version {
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

extension InAppPurchaseLocalizationV2.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseVersions
    }
}
