import Foundation
import AppStoreConnectKit_Core

public struct AnalyticsReportRequestResponse: Hashable, Codable, Sendable {
    public var data: AnalyticsReportRequest

    public var included: [AnalyticsReport]?

    public var links: DocumentLinks

    public init(
        data: AnalyticsReportRequest,
        included: [AnalyticsReport]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}
