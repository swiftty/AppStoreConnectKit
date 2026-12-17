import Foundation
import AppStoreConnectKit_Core

public struct AppUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .apps,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension AppUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var accessibilityUrl: URL?

        public var bundleId: String?

        public var primaryLocale: String?

        public var subscriptionStatusUrl: URL?

        public var subscriptionStatusUrlVersion: SubscriptionStatusUrlVersion?

        public var subscriptionStatusUrlForSandbox: URL?

        public var subscriptionStatusUrlVersionForSandbox: SubscriptionStatusUrlVersion?

        public var contentRightsDeclaration: ContentRightsDeclaration?

        public var streamlinedPurchasingEnabled: Bool?

        public var groupPurchaseInvitationMode: GroupPurchaseInvitationMode?

        public init(
            accessibilityUrl: URL? = nil,
            bundleId: String? = nil,
            primaryLocale: String? = nil,
            subscriptionStatusUrl: URL? = nil,
            subscriptionStatusUrlVersion: SubscriptionStatusUrlVersion? = nil,
            subscriptionStatusUrlForSandbox: URL? = nil,
            subscriptionStatusUrlVersionForSandbox: SubscriptionStatusUrlVersion? = nil,
            contentRightsDeclaration: ContentRightsDeclaration? = nil,
            streamlinedPurchasingEnabled: Bool? = nil,
            groupPurchaseInvitationMode: GroupPurchaseInvitationMode? = nil
        ) {
            self.accessibilityUrl = accessibilityUrl
            self.bundleId = bundleId
            self.primaryLocale = primaryLocale
            self.subscriptionStatusUrl = subscriptionStatusUrl
            self.subscriptionStatusUrlVersion = subscriptionStatusUrlVersion
            self.subscriptionStatusUrlForSandbox = subscriptionStatusUrlForSandbox
            self.subscriptionStatusUrlVersionForSandbox = subscriptionStatusUrlVersionForSandbox
            self.contentRightsDeclaration = contentRightsDeclaration
            self.streamlinedPurchasingEnabled = streamlinedPurchasingEnabled
            self.groupPurchaseInvitationMode = groupPurchaseInvitationMode
        }

        private enum CodingKeys: String, CodingKey {
            case accessibilityUrl
            case bundleId
            case primaryLocale
            case subscriptionStatusUrl
            case subscriptionStatusUrlVersion
            case subscriptionStatusUrlForSandbox
            case subscriptionStatusUrlVersionForSandbox
            case contentRightsDeclaration
            case streamlinedPurchasingEnabled
            case groupPurchaseInvitationMode
        }
    }
}

extension AppUpdateRequest.DataValue.Attributes {
    public struct ContentRightsDeclaration: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var doesNotUseThirdPartyContent: Self { Self(rawValue: "DOES_NOT_USE_THIRD_PARTY_CONTENT") }
        public static var usesThirdPartyContent: Self { Self(rawValue: "USES_THIRD_PARTY_CONTENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct GroupPurchaseInvitationMode: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appleHosted: Self { Self(rawValue: "APPLE_HOSTED") }
        public static var developerHosted: Self { Self(rawValue: "DEVELOPER_HOSTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
