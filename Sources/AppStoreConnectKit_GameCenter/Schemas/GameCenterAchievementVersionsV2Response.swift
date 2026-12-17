import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementVersionsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterAchievementVersionV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterAchievementVersionV2],
        included: [Included]? = nil,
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

extension GameCenterAchievementVersionsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizationV2(GameCenterAchievementLocalizationV2)

        case gameCenterAchievementV2(GameCenterAchievementV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievementLocalizationV2(try GameCenterAchievementLocalizationV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAchievementV2(try GameCenterAchievementV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterAchievementLocalizationV2(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievementV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
