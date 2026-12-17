import Foundation

public struct CapabilitySetting: Hashable, Codable, Sendable {
    public var key: Key?

    public var name: String?

    public var description: String?

    public var enabledByDefault: Bool?

    public var visible: Bool?

    public var allowedInstances: AllowedInstances?

    public var minInstances: Int?

    public var options: [CapabilityOption]?

    public init(
        key: Key? = nil,
        name: String? = nil,
        description: String? = nil,
        enabledByDefault: Bool? = nil,
        visible: Bool? = nil,
        allowedInstances: AllowedInstances? = nil,
        minInstances: Int? = nil,
        options: [CapabilityOption]? = nil
    ) {
        self.key = key
        self.name = name
        self.description = description
        self.enabledByDefault = enabledByDefault
        self.visible = visible
        self.allowedInstances = allowedInstances
        self.minInstances = minInstances
        self.options = options
    }

    private enum CodingKeys: String, CodingKey {
        case key
        case name
        case description
        case enabledByDefault
        case visible
        case allowedInstances
        case minInstances
        case options
    }
}

extension CapabilitySetting {
    public struct Key: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var icloudVersion: Self { Self(rawValue: "ICLOUD_VERSION") }
        public static var dataProtectionPermissionLevel: Self { Self(rawValue: "DATA_PROTECTION_PERMISSION_LEVEL") }
        public static var appleIDAuthAppConsent: Self { Self(rawValue: "APPLE_ID_AUTH_APP_CONSENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct AllowedInstances: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var entry: Self { Self(rawValue: "ENTRY") }
        public static var single: Self { Self(rawValue: "SINGLE") }
        public static var multiple: Self { Self(rawValue: "MULTIPLE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
