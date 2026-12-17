import Foundation
import AppStoreConnectKit_Core

public struct Profile: Hashable, Codable, Sendable {
    public var type: `Type` = .profiles

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .profiles,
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

extension Profile {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case profiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var platform: BundleIdPlatform?

        public var profileType: ProfileType?

        public var profileState: ProfileState?

        public var profileContent: String?

        public var uuid: String?

        public var createdDate: String?

        public var expirationDate: String?

        public init(
            name: String? = nil,
            platform: BundleIdPlatform? = nil,
            profileType: ProfileType? = nil,
            profileState: ProfileState? = nil,
            profileContent: String? = nil,
            uuid: String? = nil,
            createdDate: String? = nil,
            expirationDate: String? = nil
        ) {
            self.name = name
            self.platform = platform
            self.profileType = profileType
            self.profileState = profileState
            self.profileContent = profileContent
            self.uuid = uuid
            self.createdDate = createdDate
            self.expirationDate = expirationDate
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case profileType
            case profileState
            case profileContent
            case uuid
            case createdDate
            case expirationDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var bundleId: BundleId?

        public var devices: Devices?

        public var certificates: Certificates?

        public init(
            bundleId: BundleId? = nil,
            devices: Devices? = nil,
            certificates: Certificates? = nil
        ) {
            self.bundleId = bundleId
            self.devices = devices
            self.certificates = certificates
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
            case devices
            case certificates
        }
    }
}

extension Profile.Attributes {
    public struct ProfileType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var iOSAppDevelopment: Self { Self(rawValue: "IOS_APP_DEVELOPMENT") }
        public static var iOSAppStore: Self { Self(rawValue: "IOS_APP_STORE") }
        public static var iOSAppAdhoc: Self { Self(rawValue: "IOS_APP_ADHOC") }
        public static var iOSAppInhouse: Self { Self(rawValue: "IOS_APP_INHOUSE") }
        public static var macAppDevelopment: Self { Self(rawValue: "MAC_APP_DEVELOPMENT") }
        public static var macAppStore: Self { Self(rawValue: "MAC_APP_STORE") }
        public static var macAppDirect: Self { Self(rawValue: "MAC_APP_DIRECT") }
        public static var tvOSAppDevelopment: Self { Self(rawValue: "TVOS_APP_DEVELOPMENT") }
        public static var tvOSAppStore: Self { Self(rawValue: "TVOS_APP_STORE") }
        public static var tvOSAppAdhoc: Self { Self(rawValue: "TVOS_APP_ADHOC") }
        public static var tvOSAppInhouse: Self { Self(rawValue: "TVOS_APP_INHOUSE") }
        public static var macCatalystAppDevelopment: Self { Self(rawValue: "MAC_CATALYST_APP_DEVELOPMENT") }
        public static var macCatalystAppStore: Self { Self(rawValue: "MAC_CATALYST_APP_STORE") }
        public static var macCatalystAppDirect: Self { Self(rawValue: "MAC_CATALYST_APP_DIRECT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ProfileState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var active: Self { Self(rawValue: "ACTIVE") }
        public static var invalid: Self { Self(rawValue: "INVALID") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Profile.Relationships {
    public struct BundleId: Hashable, Codable, Sendable {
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

    public struct Devices: Hashable, Codable, Sendable {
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

    public struct Certificates: Hashable, Codable, Sendable {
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

extension Profile.Relationships.BundleId {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIds

        public var id: String

        public init(
            type: `Type` = .bundleIds,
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

extension Profile.Relationships.BundleId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }
}

extension Profile.Relationships.Devices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .devices

        public var id: String

        public init(
            type: `Type` = .devices,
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

extension Profile.Relationships.Devices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case devices
    }
}

extension Profile.Relationships.Certificates {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .certificates

        public var id: String

        public init(
            type: `Type` = .certificates,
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

extension Profile.Relationships.Certificates.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case certificates
    }
}
