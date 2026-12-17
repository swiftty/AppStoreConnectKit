import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueueResponse: Hashable, Codable, Sendable {
    public var data: GameCenterMatchmakingQueue

    public var included: [GameCenterMatchmakingRuleSet]?

    public var links: DocumentLinks

    public init(
        data: GameCenterMatchmakingQueue,
        included: [GameCenterMatchmakingRuleSet]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}
