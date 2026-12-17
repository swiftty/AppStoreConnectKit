import Foundation
import AppStoreConnectKit_Core

public struct RetentionMessageLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [RetentionMessageLocalization]

    public var included: [RetentionMessageVersion]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [RetentionMessageLocalization],
        included: [RetentionMessageVersion]? = nil,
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
