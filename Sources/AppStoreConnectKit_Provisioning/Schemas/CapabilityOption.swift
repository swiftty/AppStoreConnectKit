import Foundation

public struct CapabilityOption: Hashable, Codable, Sendable {
    public var key: Key?

    public var name: String?

    public var description: String?

    public var enabledByDefault: Bool?

    public var enabled: Bool?

    public var supportsWildcard: Bool?

    public init(
        key: Key? = nil,
        name: String? = nil,
        description: String? = nil,
        enabledByDefault: Bool? = nil,
        enabled: Bool? = nil,
        supportsWildcard: Bool? = nil
    ) {
        self.key = key
        self.name = name
        self.description = description
        self.enabledByDefault = enabledByDefault
        self.enabled = enabled
        self.supportsWildcard = supportsWildcard
    }

    private enum CodingKeys: String, CodingKey {
        case key
        case name
        case description
        case enabledByDefault
        case enabled
        case supportsWildcard
    }
}

extension CapabilityOption {
    public struct Key: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var xcode5: Self { Self(rawValue: "XCODE_5") }
        public static var xcode6: Self { Self(rawValue: "XCODE_6") }
        public static var completeProtection: Self { Self(rawValue: "COMPLETE_PROTECTION") }
        public static var protectedUnlessOpen: Self { Self(rawValue: "PROTECTED_UNLESS_OPEN") }
        public static var protectedUntilFirstUserAuth: Self { Self(rawValue: "PROTECTED_UNTIL_FIRST_USER_AUTH") }
        public static var primaryAppConsent: Self { Self(rawValue: "PRIMARY_APP_CONSENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
