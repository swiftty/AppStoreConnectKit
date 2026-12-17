import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingTeamResponse: Hashable, Codable, Sendable {
    public var data: GameCenterMatchmakingTeam

    public var links: DocumentLinks

    public init(
        data: GameCenterMatchmakingTeam,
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
