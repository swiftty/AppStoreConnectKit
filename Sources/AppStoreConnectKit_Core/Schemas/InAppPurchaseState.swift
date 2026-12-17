import Foundation

public struct InAppPurchaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var missingMetadata: Self { Self(rawValue: "MISSING_METADATA") }
    public static var waitingForUpload: Self { Self(rawValue: "WAITING_FOR_UPLOAD") }
    public static var processingContent: Self { Self(rawValue: "PROCESSING_CONTENT") }
    public static var readyToSubmit: Self { Self(rawValue: "READY_TO_SUBMIT") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var developerActionNeeded: Self { Self(rawValue: "DEVELOPER_ACTION_NEEDED") }
    public static var pendingBinaryApproval: Self { Self(rawValue: "PENDING_BINARY_APPROVAL") }
    public static var approved: Self { Self(rawValue: "APPROVED") }
    public static var developerRemovedFromSale: Self { Self(rawValue: "DEVELOPER_REMOVED_FROM_SALE") }
    public static var removedFromSale: Self { Self(rawValue: "REMOVED_FROM_SALE") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
