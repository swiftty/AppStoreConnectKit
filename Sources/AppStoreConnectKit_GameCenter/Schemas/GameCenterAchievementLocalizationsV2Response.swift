import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementLocalizationsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterAchievementLocalizationV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterAchievementLocalizationV2],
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

extension GameCenterAchievementLocalizationsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievementImageV2(GameCenterAchievementImageV2)

        case gameCenterAchievementVersionV2(GameCenterAchievementVersionV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievementImageV2(try GameCenterAchievementImageV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAchievementVersionV2(try GameCenterAchievementVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterAchievementImageV2(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievementVersionV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
