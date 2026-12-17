import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterAchievement]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterAchievement],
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

extension GameCenterAchievementsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievementLocalization(GameCenterAchievementLocalization)

        case gameCenterAchievementRelease(GameCenterAchievementRelease)

        case gameCenterAchievement(GameCenterAchievement)

        case gameCenterActivity(GameCenterActivity)

        case gameCenterDetail(GameCenterDetail)

        case gameCenterGroup(GameCenterGroup)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievementLocalization(try GameCenterAchievementLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAchievementRelease(try GameCenterAchievementRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAchievement(try GameCenterAchievement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivity(try GameCenterActivity(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterDetail(try GameCenterDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterGroup(try GameCenterGroup(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterAchievementLocalization(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievementRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievement(let value):
                try value.encode(to: encoder)
            case .gameCenterActivity(let value):
                try value.encode(to: encoder)
            case .gameCenterDetail(let value):
                try value.encode(to: encoder)
            case .gameCenterGroup(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
