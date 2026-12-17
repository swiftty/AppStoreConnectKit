import Foundation

public struct BackgroundAssetVersionExternalBetaReleaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var readyForBetaSubmission: Self { Self(rawValue: "READY_FOR_BETA_SUBMISSION") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var processingForTesting: Self { Self(rawValue: "PROCESSING_FOR_TESTING") }
    public static var readyForTesting: Self { Self(rawValue: "READY_FOR_TESTING") }
    public static var superseded: Self { Self(rawValue: "SUPERSEDED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
