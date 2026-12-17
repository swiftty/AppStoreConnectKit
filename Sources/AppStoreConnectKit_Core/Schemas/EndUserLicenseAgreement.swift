import Foundation

public struct EndUserLicenseAgreement: Hashable, Codable, Sendable {
    public var type: `Type` = .endUserLicenseAgreements

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .endUserLicenseAgreements,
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

extension EndUserLicenseAgreement {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case endUserLicenseAgreements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var agreementText: String?

        public init(agreementText: String? = nil) {
            self.agreementText = agreementText
        }

        private enum CodingKeys: String, CodingKey {
            case agreementText
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var territories: Territories?

        public init(
            app: App? = nil,
            territories: Territories? = nil
        ) {
            self.app = app
            self.territories = territories
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case territories
        }
    }
}

extension EndUserLicenseAgreement.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Territories: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension EndUserLicenseAgreement.Relationships.App {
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

extension EndUserLicenseAgreement.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension EndUserLicenseAgreement.Relationships.Territories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension EndUserLicenseAgreement.Relationships.Territories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
