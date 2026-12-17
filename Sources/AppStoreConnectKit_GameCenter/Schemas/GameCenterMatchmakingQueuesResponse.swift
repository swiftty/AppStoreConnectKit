import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueuesResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterMatchmakingQueue]

    public var included: [GameCenterMatchmakingRuleSet]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterMatchmakingQueue],
        included: [GameCenterMatchmakingRuleSet]? = nil,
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
