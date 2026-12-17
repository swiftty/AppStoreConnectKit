import Foundation

public struct ExternalBetaState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var processing: Self { Self(rawValue: "PROCESSING") }
    public static var processingException: Self { Self(rawValue: "PROCESSING_EXCEPTION") }
    public static var missingExportCompliance: Self { Self(rawValue: "MISSING_EXPORT_COMPLIANCE") }
    public static var readyForBetaTesting: Self { Self(rawValue: "READY_FOR_BETA_TESTING") }
    public static var inBetaTesting: Self { Self(rawValue: "IN_BETA_TESTING") }
    public static var expired: Self { Self(rawValue: "EXPIRED") }
    public static var readyForBetaSubmission: Self { Self(rawValue: "READY_FOR_BETA_SUBMISSION") }
    public static var inExportComplianceReview: Self { Self(rawValue: "IN_EXPORT_COMPLIANCE_REVIEW") }
    public static var waitingForBetaReview: Self { Self(rawValue: "WAITING_FOR_BETA_REVIEW") }
    public static var inBetaReview: Self { Self(rawValue: "IN_BETA_REVIEW") }
    public static var betaRejected: Self { Self(rawValue: "BETA_REJECTED") }
    public static var betaApproved: Self { Self(rawValue: "BETA_APPROVED") }
    public static var notApplicable: Self { Self(rawValue: "NOT_APPLICABLE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
