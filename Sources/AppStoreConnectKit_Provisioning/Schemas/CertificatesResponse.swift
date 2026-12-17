import Foundation
import AppStoreConnectKit_Core

public struct CertificatesResponse: Hashable, Codable, Sendable {
    public var data: [Certificate]

    public var included: [PassTypeId]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [Certificate],
        included: [PassTypeId]? = nil,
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
