import Foundation
import AppStoreConnectKit_Core

public struct AndroidToIosAppMappingDetailsResponse: Hashable, Codable, Sendable {
    public var data: [AndroidToIosAppMappingDetail]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AndroidToIosAppMappingDetail],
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
