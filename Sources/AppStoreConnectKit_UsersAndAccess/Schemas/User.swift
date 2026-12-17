import Foundation
import AppStoreConnectKit_Core

public struct User: Hashable, Codable, Sendable {
    public var type: `Type` = .users

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .users,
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

extension User {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case users
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var username: String?

        public var firstName: String?

        public var lastName: String?

        public var roles: [UserRole]?

        public var allAppsVisible: Bool?

        public var provisioningAllowed: Bool?

        public init(
            username: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            roles: [UserRole]? = nil,
            allAppsVisible: Bool? = nil,
            provisioningAllowed: Bool? = nil
        ) {
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.roles = roles
            self.allAppsVisible = allAppsVisible
            self.provisioningAllowed = provisioningAllowed
        }

        private enum CodingKeys: String, CodingKey {
            case username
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

extension User.Relationships {
    public struct VisibleApps: Hashable, Codable, Sendable {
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

extension User.Relationships.VisibleApps {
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

extension User.Relationships.VisibleApps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
