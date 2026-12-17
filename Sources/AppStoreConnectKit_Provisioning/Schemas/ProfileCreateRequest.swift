import Foundation

public struct ProfileCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension ProfileCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .profiles

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .profiles,
            attributes: Attributes,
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

extension ProfileCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case profiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var profileType: ProfileType

        public init(
            name: String,
            profileType: ProfileType
        ) {
            self.name = name
            self.profileType = profileType
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case profileType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var bundleId: BundleId

        public var devices: Devices?

        public var certificates: Certificates

        public init(
            bundleId: BundleId,
            devices: Devices? = nil,
            certificates: Certificates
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

extension ProfileCreateRequest.DataValue.Attributes {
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
}

extension ProfileCreateRequest.DataValue.Relationships {
    public struct BundleId: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Devices: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Certificates: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension ProfileCreateRequest.DataValue.Relationships.BundleId {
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

extension ProfileCreateRequest.DataValue.Relationships.BundleId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }
}

extension ProfileCreateRequest.DataValue.Relationships.Devices {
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

extension ProfileCreateRequest.DataValue.Relationships.Devices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case devices
    }
}

extension ProfileCreateRequest.DataValue.Relationships.Certificates {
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

extension ProfileCreateRequest.DataValue.Relationships.Certificates.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case certificates
    }
}
