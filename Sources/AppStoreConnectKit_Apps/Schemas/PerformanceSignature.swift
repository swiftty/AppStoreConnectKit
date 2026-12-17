import Foundation
import AppStoreConnectKit_Core

public struct PerformanceSignature: Hashable, Codable, Sendable {
    public var signatureId: String?

    public var signature: String?

    public var count: Int?

    public var weight: Double?

    public var sourceFile: String?

    public var lineNumber: Int?

    public var trendInfo: DiagnosticInsightDirection?

    public var metricsSummary: MetricsSummary?

    public init(
        signatureId: String? = nil,
        signature: String? = nil,
        count: Int? = nil,
        weight: Double? = nil,
        sourceFile: String? = nil,
        lineNumber: Int? = nil,
        trendInfo: DiagnosticInsightDirection? = nil,
        metricsSummary: MetricsSummary? = nil
    ) {
        self.signatureId = signatureId
        self.signature = signature
        self.count = count
        self.weight = weight
        self.sourceFile = sourceFile
        self.lineNumber = lineNumber
        self.trendInfo = trendInfo
        self.metricsSummary = metricsSummary
    }

    private enum CodingKeys: String, CodingKey {
        case signatureId
        case signature
        case count
        case weight
        case sourceFile
        case lineNumber
        case trendInfo
        case metricsSummary
    }
}

extension PerformanceSignature {
    public struct MetricsSummary: Hashable, Codable, Sendable {
        public var referenceVersions: [ReferenceVersions]?

        public init(referenceVersions: [ReferenceVersions]? = nil) {
            self.referenceVersions = referenceVersions
        }

        private enum CodingKeys: String, CodingKey {
            case referenceVersions
        }
    }
}

extension PerformanceSignature.MetricsSummary {
    public struct ReferenceVersions: Hashable, Codable, Sendable {
        public var version: String?

        public var value: Double?

        public init(
            version: String? = nil,
            value: Double? = nil
        ) {
            self.version = version
            self.value = value
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case value
        }
    }
}
