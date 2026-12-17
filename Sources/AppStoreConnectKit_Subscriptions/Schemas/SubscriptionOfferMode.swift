import Foundation

public struct SubscriptionOfferMode: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var payAsYouGo: Self { Self(rawValue: "PAY_AS_YOU_GO") }
    public static var payUpFront: Self { Self(rawValue: "PAY_UP_FRONT") }
    public static var freeTrial: Self { Self(rawValue: "FREE_TRIAL") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
