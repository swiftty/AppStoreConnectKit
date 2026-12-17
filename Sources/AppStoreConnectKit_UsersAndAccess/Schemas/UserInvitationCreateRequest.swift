import Foundation

public struct UserInvitationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension UserInvitationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .userInvitations

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .userInvitations,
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

extension UserInvitationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case userInvitations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var email: String

        public var firstName: String

        public var lastName: String

        public var roles: [UserRole]

        public var allAppsVisible: Bool?

        public var provisioningAllowed: Bool?

        public init(
            email: String,
            firstName: String,
            lastName: String,
            roles: [UserRole],
            allAppsVisible: Bool? = nil,
            provisioningAllowed: Bool? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.roles = roles
            self.allAppsVisible = allAppsVisible
            self.provisioningAllowed = provisioningAllowed
        }

        private enum CodingKeys: String, CodingKey {
            case email
            case firstName
            case lastName
            case roles
            case allAppsVisible
            case provisioningAllowed
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var visibleApps: VisibleApps?

        public init(visibleApps: VisibleApps? = nil) {
            self.visibleApps = visibleApps
        }

        private enum CodingKeys: String, CodingKey {
            case visibleApps
        }
    }
}

extension UserInvitationCreateRequest.DataValue.Relationships {
    public struct VisibleApps: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension UserInvitationCreateRequest.DataValue.Relationships.VisibleApps {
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

extension UserInvitationCreateRequest.DataValue.Relationships.VisibleApps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
