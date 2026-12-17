import Foundation

public struct AppStoreReviewDetailCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreReviewDetailCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreReviewDetails

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .appStoreReviewDetails,
            attributes: Attributes? = nil,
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

extension AppStoreReviewDetailCreateRequest.DataValue {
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
        public var appStoreVersion: AppStoreVersion

        public init(appStoreVersion: AppStoreVersion) {
            self.appStoreVersion = appStoreVersion
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersion
        }
    }
}

extension AppStoreReviewDetailCreateRequest.DataValue.Relationships {
    public struct AppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreReviewDetailCreateRequest.DataValue.Relationships.AppStoreVersion {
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

extension AppStoreReviewDetailCreateRequest.DataValue.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}
