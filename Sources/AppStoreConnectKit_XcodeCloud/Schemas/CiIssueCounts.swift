import Foundation

public struct CiIssueCounts: Hashable, Codable, Sendable {
    public var analyzerWarnings: Int?

    public var errors: Int?

    public var testFailures: Int?

    public var warnings: Int?

    public init(
        analyzerWarnings: Int? = nil,
        errors: Int? = nil,
        testFailures: Int? = nil,
        warnings: Int? = nil
    ) {
        self.analyzerWarnings = analyzerWarnings
        self.errors = errors
        self.testFailures = testFailures
        self.warnings = warnings
    }

    private enum CodingKeys: String, CodingKey {
        case analyzerWarnings
        case errors
        case testFailures
        case warnings
    }
}
