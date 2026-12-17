import Foundation
import AppStoreConnectKit_Core

public struct RetentionMessageLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .retentionMessageLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .retentionMessageLocalizations,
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

extension RetentionMessageLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var header: String?

        public var body: String?

        public init(
            locale: String? = nil,
            header: String? = nil,
            body: String? = nil
        ) {
            self.locale = locale
            self.header = header
            self.body = body
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case header
            case body
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var retentionMessageVersion: RetentionMessageVersion?

        public init(retentionMessageVersion: RetentionMessageVersion? = nil) {
            self.retentionMessageVersion = retentionMessageVersion
        }

        private enum CodingKeys: String, CodingKey {
            case retentionMessageVersion
        }
    }
}

extension RetentionMessageLocalization.Relationships {
    public struct RetentionMessageVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension RetentionMessageLocalization.Relationships.RetentionMessageVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageVersions

        public var id: String

        public init(
            type: `Type` = .retentionMessageVersions,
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

extension RetentionMessageLocalization.Relationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}
