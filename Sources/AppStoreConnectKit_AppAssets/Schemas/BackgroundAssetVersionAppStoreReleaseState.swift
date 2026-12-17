import Foundation

public struct BackgroundAssetVersionAppStoreReleaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
    public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var accepted: Self { Self(rawValue: "ACCEPTED") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var processingForDistribution: Self { Self(rawValue: "PROCESSING_FOR_DISTRIBUTION") }
    public static var readyForDistribution: Self { Self(rawValue: "READY_FOR_DISTRIBUTION") }
    public static var superseded: Self { Self(rawValue: "SUPERSEDED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
