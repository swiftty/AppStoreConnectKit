import Foundation

public struct SubscriptionGracePeriodDuration: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var threeDays: Self { Self(rawValue: "THREE_DAYS") }
    public static var sixteenDays: Self { Self(rawValue: "SIXTEEN_DAYS") }
    public static var twentyEightDays: Self { Self(rawValue: "TWENTY_EIGHT_DAYS") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
