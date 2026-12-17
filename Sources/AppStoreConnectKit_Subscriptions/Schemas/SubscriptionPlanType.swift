import Foundation

public struct SubscriptionPlanType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var monthly: Self { Self(rawValue: "MONTHLY") }
    public static var upfront: Self { Self(rawValue: "UPFRONT") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
