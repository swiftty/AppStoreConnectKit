import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardImageV2Response: Hashable, Codable, Sendable {
    public var data: GameCenterLeaderboardImageV2

    public var included: [GameCenterLeaderboardLocalizationV2]?

    public var links: DocumentLinks

    public init(
        data: GameCenterLeaderboardImageV2,
        included: [GameCenterLeaderboardLocalizationV2]? = nil,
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
