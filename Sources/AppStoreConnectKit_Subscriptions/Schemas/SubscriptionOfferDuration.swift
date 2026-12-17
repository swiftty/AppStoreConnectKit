import Foundation

public struct SubscriptionOfferDuration: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var threeDays: Self { Self(rawValue: "THREE_DAYS") }
    public static var oneWeek: Self { Self(rawValue: "ONE_WEEK") }
    public static var twoWeeks: Self { Self(rawValue: "TWO_WEEKS") }
    public static var oneMonth: Self { Self(rawValue: "ONE_MONTH") }
    public static var twoMonths: Self { Self(rawValue: "TWO_MONTHS") }
    public static var threeMonths: Self { Self(rawValue: "THREE_MONTHS") }
    public static var sixMonths: Self { Self(rawValue: "SIX_MONTHS") }
    public static var oneYear: Self { Self(rawValue: "ONE_YEAR") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
