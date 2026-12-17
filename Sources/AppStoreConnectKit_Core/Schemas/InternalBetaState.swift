import Foundation

public struct InternalBetaState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var processing: Self { Self(rawValue: "PROCESSING") }
    public static var processingException: Self { Self(rawValue: "PROCESSING_EXCEPTION") }
    public static var missingExportCompliance: Self { Self(rawValue: "MISSING_EXPORT_COMPLIANCE") }
    public static var readyForBetaTesting: Self { Self(rawValue: "READY_FOR_BETA_TESTING") }
    public static var inBetaTesting: Self { Self(rawValue: "IN_BETA_TESTING") }
    public static var expired: Self { Self(rawValue: "EXPIRED") }
    public static var inExportComplianceReview: Self { Self(rawValue: "IN_EXPORT_COMPLIANCE_REVIEW") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
