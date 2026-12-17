import Foundation

public struct RetentionMessageLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension RetentionMessageLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .retentionMessageLocalizations,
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

extension RetentionMessageLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var header: String?

        public var body: String?

        public init(
            locale: String,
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
        public var retentionMessageVersion: RetentionMessageVersion

        public init(retentionMessageVersion: RetentionMessageVersion) {
            self.retentionMessageVersion = retentionMessageVersion
        }

        private enum CodingKeys: String, CodingKey {
            case retentionMessageVersion
        }
    }
}

extension RetentionMessageLocalizationCreateRequest.DataValue.Relationships {
    public struct RetentionMessageVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension RetentionMessageLocalizationCreateRequest.DataValue.Relationships.RetentionMessageVersion {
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

extension RetentionMessageLocalizationCreateRequest.DataValue.Relationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}
