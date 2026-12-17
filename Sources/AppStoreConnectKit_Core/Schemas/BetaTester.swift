import Foundation

public struct BetaTester: Hashable, Codable, Sendable {
    public var type: `Type` = .betaTesters

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaTesters,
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

extension BetaTester {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var firstName: String?

        public var lastName: String?

        public var email: String?

        public var inviteType: BetaInviteType?

        public var state: BetaTesterState?

        public var appDevices: [AppDevices]?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            inviteType: BetaInviteType? = nil,
            state: BetaTesterState? = nil,
            appDevices: [AppDevices]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.inviteType = inviteType
            self.state = state
            self.appDevices = appDevices
        }

        private enum CodingKeys: String, CodingKey {
            case firstName
            case lastName
            case email
            case inviteType
            case state
            case appDevices
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var apps: Apps?

        public var betaGroups: BetaGroups?

        public var builds: Builds?

        public init(
            apps: Apps? = nil,
            betaGroups: BetaGroups? = nil,
            builds: Builds? = nil
        ) {
            self.apps = apps
            self.betaGroups = betaGroups
            self.builds = builds
        }

        private enum CodingKeys: String, CodingKey {
            case apps
            case betaGroups
            case builds
        }
    }
}

extension BetaTester.Attributes {
    public struct AppDevices: Hashable, Codable, Sendable {
        public var model: String?

        public var platform: Platform?

        public var osVersion: String?

        public var appBuildVersion: String?

        public init(
            model: String? = nil,
            platform: Platform? = nil,
            osVersion: String? = nil,
            appBuildVersion: String? = nil
        ) {
            self.model = model
            self.platform = platform
            self.osVersion = osVersion
            self.appBuildVersion = appBuildVersion
        }

        private enum CodingKeys: String, CodingKey {
            case model
            case platform
            case osVersion
            case appBuildVersion
        }
    }
}

extension BetaTester.Attributes.AppDevices {
    public struct Platform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var iOS: Self { Self(rawValue: "IOS") }
        public static var macOS: Self { Self(rawValue: "MAC_OS") }
        public static var tvOS: Self { Self(rawValue: "TV_OS") }
        public static var watchOS: Self { Self(rawValue: "WATCH_OS") }
        public static var visionOS: Self { Self(rawValue: "VISION_OS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension BetaTester.Relationships {
    public struct Apps: Hashable, Codable, Sendable {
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

    public struct BetaGroups: Hashable, Codable, Sendable {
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

    public struct Builds: Hashable, Codable, Sendable {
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

extension BetaTester.Relationships.Apps {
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

extension BetaTester.Relationships.Apps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension BetaTester.Relationships.BetaGroups {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var id: String

        public init(
            type: `Type` = .betaGroups,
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

extension BetaTester.Relationships.BetaGroups.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }
}

extension BetaTester.Relationships.Builds {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension BetaTester.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
