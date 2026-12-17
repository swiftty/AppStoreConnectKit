import Foundation
import AppStoreConnectKit_Core

public struct AnalyticsReportResponse: Hashable, Codable, Sendable {
    public var data: AnalyticsReport

    public var links: DocumentLinks

    public init(
        data: AnalyticsReport,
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
