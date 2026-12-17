import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementImageV2Response: Hashable, Codable, Sendable {
    public var data: GameCenterAchievementImageV2

    public var included: [GameCenterAchievementLocalizationV2]?

    public var links: DocumentLinks

    public init(
        data: GameCenterAchievementImageV2,
        included: [GameCenterAchievementLocalizationV2]? = nil,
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
