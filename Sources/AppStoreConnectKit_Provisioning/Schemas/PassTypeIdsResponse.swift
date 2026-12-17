import Foundation
import AppStoreConnectKit_Core

public struct PassTypeIdsResponse: Hashable, Codable, Sendable {
    public var data: [PassTypeId]

    public var included: [Certificate]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [PassTypeId],
        included: [Certificate]? = nil,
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
