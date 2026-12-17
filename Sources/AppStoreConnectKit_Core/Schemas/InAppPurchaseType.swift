import Foundation

public struct InAppPurchaseType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var consumable: Self { Self(rawValue: "CONSUMABLE") }
    public static var nonConsumable: Self { Self(rawValue: "NON_CONSUMABLE") }
    public static var nonRenewingSubscription: Self { Self(rawValue: "NON_RENEWING_SUBSCRIPTION") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
