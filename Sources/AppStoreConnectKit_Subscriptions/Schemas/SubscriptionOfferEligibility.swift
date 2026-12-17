import Foundation

public struct SubscriptionOfferEligibility: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var stackWithIntroOffers: Self { Self(rawValue: "STACK_WITH_INTRO_OFFERS") }
    public static var replaceIntroOffers: Self { Self(rawValue: "REPLACE_INTRO_OFFERS") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
