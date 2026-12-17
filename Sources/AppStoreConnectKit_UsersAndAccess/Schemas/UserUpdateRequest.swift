import Foundation

public struct UserUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension UserUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .users

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .users,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }
}

extension UserUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case users
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var roles: [UserRole]?

        public var allAppsVisible: Bool?

        public var provisioningAllowed: Bool?

        public init(
            roles: [UserRole]? = nil,
            allAppsVisible: Bool? = nil,
            provisioningAllowed: Bool? = nil
        ) {
            self.roles = roles
            self.allAppsVisible = allAppsVisible
            self.provisioningAllowed = provisioningAllowed
        }

        private enum CodingKeys: String, CodingKey {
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

extension UserUpdateRequest.DataValue.Relationships {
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

extension UserUpdateRequest.DataValue.Relationships.VisibleApps {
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

extension UserUpdateRequest.DataValue.Relationships.VisibleApps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
