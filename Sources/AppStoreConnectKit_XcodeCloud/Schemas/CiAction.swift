import Foundation
import AppStoreConnectKit_Core

public struct CiAction: Hashable, Codable, Sendable {
    public var name: String?

    public var actionType: CiActionType?

    public var destination: Destination?

    public var buildDistributionAudience: BuildAudienceType?

    public var testConfiguration: TestConfiguration?

    public var scheme: String?

    public var platform: Platform?

    public var isRequiredToPass: Bool?

    public init(
        name: String? = nil,
        actionType: CiActionType? = nil,
        destination: Destination? = nil,
        buildDistributionAudience: BuildAudienceType? = nil,
        testConfiguration: TestConfiguration? = nil,
        scheme: String? = nil,
        platform: Platform? = nil,
        isRequiredToPass: Bool? = nil
    ) {
        self.name = name
        self.actionType = actionType
        self.destination = destination
        self.buildDistributionAudience = buildDistributionAudience
        self.testConfiguration = testConfiguration
        self.scheme = scheme
        self.platform = platform
        self.isRequiredToPass = isRequiredToPass
    }

    private enum CodingKeys: String, CodingKey {
        case name
        case actionType
        case destination
        case buildDistributionAudience
        case testConfiguration
        case scheme
        case platform
        case isRequiredToPass
    }
}

extension CiAction {
    public struct Destination: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var anyIOSDevice: Self { Self(rawValue: "ANY_IOS_DEVICE") }
        public static var anyIOSSimulator: Self { Self(rawValue: "ANY_IOS_SIMULATOR") }
        public static var anyTvOSDevice: Self { Self(rawValue: "ANY_TVOS_DEVICE") }
        public static var anyTvOSSimulator: Self { Self(rawValue: "ANY_TVOS_SIMULATOR") }
        public static var anyWatchOSDevice: Self { Self(rawValue: "ANY_WATCHOS_DEVICE") }
        public static var anyWatchOSSimulator: Self { Self(rawValue: "ANY_WATCHOS_SIMULATOR") }
        public static var anyMac: Self { Self(rawValue: "ANY_MAC") }
        public static var anyMacCatalyst: Self { Self(rawValue: "ANY_MAC_CATALYST") }
        public static var anyVisionOSDevice: Self { Self(rawValue: "ANY_VISIONOS_DEVICE") }
        public static var anyVisionOSSimulator: Self { Self(rawValue: "ANY_VISIONOS_SIMULATOR") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct TestConfiguration: Hashable, Codable, Sendable {
        public var kind: Kind?

        public var testPlanName: String?

        public var testDestinations: [CiTestDestination]?

        public init(
            kind: Kind? = nil,
            testPlanName: String? = nil,
            testDestinations: [CiTestDestination]? = nil
        ) {
            self.kind = kind
            self.testPlanName = testPlanName
            self.testDestinations = testDestinations
        }

        private enum CodingKeys: String, CodingKey {
            case kind
            case testPlanName
            case testDestinations
        }
    }

    public struct Platform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var macOS: Self { Self(rawValue: "MACOS") }
        public static var iOS: Self { Self(rawValue: "IOS") }
        public static var tvOS: Self { Self(rawValue: "TVOS") }
        public static var watchOS: Self { Self(rawValue: "WATCHOS") }
        public static var visionOS: Self { Self(rawValue: "VISIONOS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension CiAction.TestConfiguration {
    public struct Kind: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var useSchemeSettings: Self { Self(rawValue: "USE_SCHEME_SETTINGS") }
        public static var specificTestPlans: Self { Self(rawValue: "SPECIFIC_TEST_PLANS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
