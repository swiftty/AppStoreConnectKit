import Foundation
import AppStoreConnectKit_Core

public struct GameCenterScoreModerationResponse: Hashable, Codable, Sendable {
    public var data: GameCenterScoreModeration

    public var included: [GameCenterDetailPlayer]?

    public var links: DocumentLinks

    public init(
        data: GameCenterScoreModeration,
        included: [GameCenterDetailPlayer]? = nil,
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
