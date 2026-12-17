import Foundation
import AppStoreConnectKit_Core

public struct SandboxTesterV2: Hashable, Codable, Sendable {
    public var type: `Type` = .sandboxTesters

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .sandboxTesters,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension SandboxTesterV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case sandboxTesters
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var firstName: String?

        public var lastName: String?

        public var acAccountName: String?

        public var territory: TerritoryCode?

        public var applePayCompatible: Bool?

        public var interruptPurchases: Bool?

        public var subscriptionRenewalRate: SubscriptionRenewalRate?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            acAccountName: String? = nil,
            territory: TerritoryCode? = nil,
            applePayCompatible: Bool? = nil,
            interruptPurchases: Bool? = nil,
            subscriptionRenewalRate: SubscriptionRenewalRate? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.acAccountName = acAccountName
            self.territory = territory
            self.applePayCompatible = applePayCompatible
            self.interruptPurchases = interruptPurchases
            self.subscriptionRenewalRate = subscriptionRenewalRate
        }

        private enum CodingKeys: String, CodingKey {
            case firstName
            case lastName
            case acAccountName
            case territory
            case applePayCompatible
            case interruptPurchases
            case subscriptionRenewalRate
        }
    }
}

extension SandboxTesterV2.Attributes {
    public struct SubscriptionRenewalRate: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var monthlyRenewalEveryOneHour: Self { Self(rawValue: "MONTHLY_RENEWAL_EVERY_ONE_HOUR") }
        public static var monthlyRenewalEveryThirtyMinutes: Self { Self(rawValue: "MONTHLY_RENEWAL_EVERY_THIRTY_MINUTES") }
        public static var monthlyRenewalEveryFifteenMinutes: Self { Self(rawValue: "MONTHLY_RENEWAL_EVERY_FIFTEEN_MINUTES") }
        public static var monthlyRenewalEveryFiveMinutes: Self { Self(rawValue: "MONTHLY_RENEWAL_EVERY_FIVE_MINUTES") }
        public static var monthlyRenewalEveryThreeMinutes: Self { Self(rawValue: "MONTHLY_RENEWAL_EVERY_THREE_MINUTES") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
