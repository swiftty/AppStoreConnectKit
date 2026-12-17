import Foundation

public struct SubscriptionCustomerEligibility: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var new: Self { Self(rawValue: "NEW") }
    public static var existing: Self { Self(rawValue: "EXISTING") }
    public static var expired: Self { Self(rawValue: "EXPIRED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
