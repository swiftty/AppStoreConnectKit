import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRuleResponse: Hashable, Codable, Sendable {
    public var data: GameCenterMatchmakingRule

    public var links: DocumentLinks

    public init(
        data: GameCenterMatchmakingRule,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
