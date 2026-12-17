import Foundation
import AppStoreConnectKit_Core

public struct CiXcodeVersionsResponse: Hashable, Codable, Sendable {
    public var data: [CiXcodeVersion]

    public var included: [CiMacOsVersion]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [CiXcodeVersion],
        included: [CiMacOsVersion]? = nil,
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
