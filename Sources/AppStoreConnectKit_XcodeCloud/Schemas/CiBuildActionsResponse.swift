import Foundation
import AppStoreConnectKit_Core

public struct CiBuildActionsResponse: Hashable, Codable, Sendable {
    public var data: [CiBuildAction]

    public var included: [CiBuildRun]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [CiBuildAction],
        included: [CiBuildRun]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}
