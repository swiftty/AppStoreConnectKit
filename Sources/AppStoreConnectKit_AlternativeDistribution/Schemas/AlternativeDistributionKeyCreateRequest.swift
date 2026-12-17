import Foundation

public struct AlternativeDistributionKeyCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AlternativeDistributionKeyCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionKeys

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .alternativeDistributionKeys,
            attributes: Attributes,
            relationships: Relationships? = nil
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

extension AlternativeDistributionKeyCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionKeys
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }

        private enum CodingKeys: String, CodingKey {
            case publicKey
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public init(app: App? = nil) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AlternativeDistributionKeyCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AlternativeDistributionKeyCreateRequest.DataValue.Relationships.App {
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

extension AlternativeDistributionKeyCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
