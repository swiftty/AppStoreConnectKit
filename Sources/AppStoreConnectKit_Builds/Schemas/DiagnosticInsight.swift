import Foundation
import AppStoreConnectKit_Core

public struct DiagnosticInsight: Hashable, Codable, Sendable {
    public var insightType: DiagnosticInsightType?

    public var direction: DiagnosticInsightDirection?

    public var referenceVersions: [ReferenceVersions]?

    public init(
        insightType: DiagnosticInsightType? = nil,
        direction: DiagnosticInsightDirection? = nil,
        referenceVersions: [ReferenceVersions]? = nil
    ) {
        self.insightType = insightType
        self.direction = direction
        self.referenceVersions = referenceVersions
    }

    private enum CodingKeys: String, CodingKey {
        case insightType
        case direction
        case referenceVersions
    }
}

extension DiagnosticInsight {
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
