import Foundation

public struct AppAssetLibraryPlacementState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var assetProcessing: Self { Self(rawValue: "ASSET_PROCESSING") }
    public static var failed: Self { Self(rawValue: "FAILED") }
    public static var parentPrepareForSubmission: Self { Self(rawValue: "PARENT_PREPARE_FOR_SUBMISSION") }
    public static var parentReadyForReview: Self { Self(rawValue: "PARENT_READY_FOR_REVIEW") }
    public static var parentWaitingForReview: Self { Self(rawValue: "PARENT_WAITING_FOR_REVIEW") }
    public static var parentInReview: Self { Self(rawValue: "PARENT_IN_REVIEW") }
    public static var parentApproved: Self { Self(rawValue: "PARENT_APPROVED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
