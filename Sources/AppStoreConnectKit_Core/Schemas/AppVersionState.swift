import Foundation

public struct AppVersionState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var accepted: Self { Self(rawValue: "ACCEPTED") }
    public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var invalidBinary: Self { Self(rawValue: "INVALID_BINARY") }
    public static var metadataRejected: Self { Self(rawValue: "METADATA_REJECTED") }
    public static var pendingAppleRelease: Self { Self(rawValue: "PENDING_APPLE_RELEASE") }
    public static var pendingDeveloperRelease: Self { Self(rawValue: "PENDING_DEVELOPER_RELEASE") }
    public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
    public static var processingForDistribution: Self { Self(rawValue: "PROCESSING_FOR_DISTRIBUTION") }
    public static var readyForDistribution: Self { Self(rawValue: "READY_FOR_DISTRIBUTION") }
    public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
    public static var waitingForExportCompliance: Self { Self(rawValue: "WAITING_FOR_EXPORT_COMPLIANCE") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
