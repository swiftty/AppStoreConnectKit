import Foundation

public struct BetaTestersWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: [BetaTester]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaTester],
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
