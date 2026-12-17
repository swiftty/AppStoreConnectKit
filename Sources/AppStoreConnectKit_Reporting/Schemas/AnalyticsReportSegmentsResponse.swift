import Foundation
import AppStoreConnectKit_Core

public struct AnalyticsReportSegmentsResponse: Hashable, Codable, Sendable {
    public var data: [AnalyticsReportSegment]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AnalyticsReportSegment],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
    }
}
