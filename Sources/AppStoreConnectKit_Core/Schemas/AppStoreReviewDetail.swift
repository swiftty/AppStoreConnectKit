import Foundation

public struct AppStoreReviewDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreReviewDetails

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreReviewDetails,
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

extension AppStoreReviewDetail {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreReviewDetails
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
        public var appStoreVersion: AppStoreVersion?

        public var appStoreReviewAttachments: AppStoreReviewAttachments?

        public init(
            appStoreVersion: AppStoreVersion? = nil,
            appStoreReviewAttachments: AppStoreReviewAttachments? = nil
        ) {
            self.appStoreVersion = appStoreVersion
            self.appStoreReviewAttachments = appStoreReviewAttachments
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersion
            case appStoreReviewAttachments
        }
    }
}

extension AppStoreReviewDetail.Relationships {
    public struct AppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreReviewAttachments: Hashable, Codable, Sendable {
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

extension AppStoreReviewDetail.Relationships.AppStoreVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppStoreReviewDetail.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppStoreReviewDetail.Relationships.AppStoreReviewAttachments {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreReviewAttachments

        public var id: String

        public init(
            type: `Type` = .appStoreReviewAttachments,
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

extension AppStoreReviewDetail.Relationships.AppStoreReviewAttachments.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreReviewAttachments
    }
}
