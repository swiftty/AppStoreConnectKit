import Foundation
import AppStoreConnectKit_Core

public struct SandboxTesterV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SandboxTesterV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .sandboxTesters

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .sandboxTesters,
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

extension SandboxTesterV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case sandboxTesters
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var territory: TerritoryCode?

        public var interruptPurchases: Bool?

        public var subscriptionRenewalRate: SubscriptionRenewalRate?

        public init(
            territory: TerritoryCode? = nil,
            interruptPurchases: Bool? = nil,
            subscriptionRenewalRate: SubscriptionRenewalRate? = nil
        ) {
            self.territory = territory
            self.interruptPurchases = interruptPurchases
            self.subscriptionRenewalRate = subscriptionRenewalRate
        }

        private enum CodingKeys: String, CodingKey {
            case territory
            case interruptPurchases
            case subscriptionRenewalRate
        }
    }
}

extension SandboxTesterV2UpdateRequest.DataValue.Attributes {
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
