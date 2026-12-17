import Foundation
import AppStoreConnectKit_Core

public struct RoutingAppCoverageResponse: Hashable, Codable, Sendable {
    public var data: RoutingAppCoverage

    public var included: [AppStoreVersion]?

    public var links: DocumentLinks

    public init(
        data: RoutingAppCoverage,
        included: [AppStoreVersion]? = nil,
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
