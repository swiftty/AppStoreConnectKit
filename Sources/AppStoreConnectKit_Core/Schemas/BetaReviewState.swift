import Foundation

public struct BetaReviewState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var approved: Self { Self(rawValue: "APPROVED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
