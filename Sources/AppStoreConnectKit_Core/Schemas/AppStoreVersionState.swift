import Foundation

public struct AppStoreVersionState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var accepted: Self { Self(rawValue: "ACCEPTED") }
    public static var developerRemovedFromSale: Self { Self(rawValue: "DEVELOPER_REMOVED_FROM_SALE") }
    public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var invalidBinary: Self { Self(rawValue: "INVALID_BINARY") }
    public static var metadataRejected: Self { Self(rawValue: "METADATA_REJECTED") }
    public static var pendingAppleRelease: Self { Self(rawValue: "PENDING_APPLE_RELEASE") }
    public static var pendingContract: Self { Self(rawValue: "PENDING_CONTRACT") }
    public static var pendingDeveloperRelease: Self { Self(rawValue: "PENDING_DEVELOPER_RELEASE") }
    public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
    public static var preorderReadyForSale: Self { Self(rawValue: "PREORDER_READY_FOR_SALE") }
    public static var processingForAppStore: Self { Self(rawValue: "PROCESSING_FOR_APP_STORE") }
    public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
    public static var readyForSale: Self { Self(rawValue: "READY_FOR_SALE") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var removedFromSale: Self { Self(rawValue: "REMOVED_FROM_SALE") }
    public static var waitingForExportCompliance: Self { Self(rawValue: "WAITING_FOR_EXPORT_COMPLIANCE") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
    public static var notApplicable: Self { Self(rawValue: "NOT_APPLICABLE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
