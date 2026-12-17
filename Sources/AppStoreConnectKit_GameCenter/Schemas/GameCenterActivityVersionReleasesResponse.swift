import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityVersionReleasesResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterActivityVersionRelease]

    public var included: [GameCenterActivityVersion]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterActivityVersionRelease],
        included: [GameCenterActivityVersion]? = nil,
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
