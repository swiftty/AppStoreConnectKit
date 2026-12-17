import Foundation
import AppStoreConnectKit_Core

public struct BuildBetaDetailsResponse: Hashable, Codable, Sendable {
    public var data: [BuildBetaDetail]

    public var included: [Build]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BuildBetaDetail],
        included: [Build]? = nil,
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
