import Foundation

public struct AppAssetLibraryAssetState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var awaitingUpload: Self { Self(rawValue: "AWAITING_UPLOAD") }
    public static var uploadComplete: Self { Self(rawValue: "UPLOAD_COMPLETE") }
    public static var failed: Self { Self(rawValue: "FAILED") }
    public static var complete: Self { Self(rawValue: "COMPLETE") }
    public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
    public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var accepted: Self { Self(rawValue: "ACCEPTED") }
    public static var approved: Self { Self(rawValue: "APPROVED") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var archived: Self { Self(rawValue: "ARCHIVED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
