import Foundation

public struct BetaAppReviewDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .betaAppReviewDetails

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaAppReviewDetails,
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

extension BetaAppReviewDetail {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppReviewDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var contactFirstName: String?

        public var contactLastName: String?

        public var contactPhone: String?

        public var contactEmail: String?

        public var demoAccountName: String?

        public var demoAccountPassword: String?

        public var demoAccountRequired: Bool?

        public var notes: String?

        public init(
            contactFirstName: String? = nil,
            contactLastName: String? = nil,
            contactPhone: String? = nil,
            contactEmail: String? = nil,
            demoAccountName: String? = nil,
            demoAccountPassword: String? = nil,
            demoAccountRequired: Bool? = nil,
            notes: String? = nil
        ) {
            self.contactFirstName = contactFirstName
            self.contactLastName = contactLastName
            self.contactPhone = contactPhone
            self.contactEmail = contactEmail
            self.demoAccountName = demoAccountName
            self.demoAccountPassword = demoAccountPassword
            self.demoAccountRequired = demoAccountRequired
            self.notes = notes
        }

        private enum CodingKeys: String, CodingKey {
            case contactFirstName
            case contactLastName
            case contactPhone
            case contactEmail
            case demoAccountName
            case demoAccountPassword
            case demoAccountRequired
            case notes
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

extension BetaAppReviewDetail.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension BetaAppReviewDetail.Relationships.App {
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

extension BetaAppReviewDetail.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
