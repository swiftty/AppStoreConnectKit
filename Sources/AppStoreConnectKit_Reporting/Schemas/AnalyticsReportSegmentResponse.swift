import Foundation
import AppStoreConnectKit_Core

public struct AnalyticsReportSegmentResponse: Hashable, Codable, Sendable {
    public var data: AnalyticsReportSegment

    public var links: DocumentLinks

    public init(
        data: AnalyticsReportSegment,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
