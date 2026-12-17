import Foundation
import AppStoreConnectKit_Core

public struct GameCenterDetailsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterDetail]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterDetail],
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

extension GameCenterDetailsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appStoreVersion(AppStoreVersion)

        case app(App)

        case gameCenterAchievementRelease(GameCenterAchievementRelease)

        case gameCenterAchievement(GameCenterAchievement)

        case gameCenterActivity(GameCenterActivity)

        case gameCenterActivityVersionRelease(GameCenterActivityVersionRelease)

        case gameCenterAppVersion(GameCenterAppVersion)

        case gameCenterChallengeVersionRelease(GameCenterChallengeVersionRelease)

        case gameCenterChallenge(GameCenterChallenge)

        case gameCenterGroup(GameCenterGroup)

        case gameCenterLeaderboardRelease(GameCenterLeaderboardRelease)

        case gameCenterLeaderboardSetRelease(GameCenterLeaderboardSetRelease)

        case gameCenterLeaderboardSet(GameCenterLeaderboardSet)

        case gameCenterLeaderboard(GameCenterLeaderboard)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .app(try App(from: decoder))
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
                    return .gameCenterActivityVersionRelease(try GameCenterActivityVersionRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAppVersion(try GameCenterAppVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallengeVersionRelease(try GameCenterChallengeVersionRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallenge(try GameCenterChallenge(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterGroup(try GameCenterGroup(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardRelease(try GameCenterLeaderboardRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSetRelease(try GameCenterLeaderboardSetRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSet(try GameCenterLeaderboardSet(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboard(try GameCenterLeaderboard(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievementRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievement(let value):
                try value.encode(to: encoder)
            case .gameCenterActivity(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityVersionRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterAppVersion(let value):
                try value.encode(to: encoder)
            case .gameCenterChallengeVersionRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterChallenge(let value):
                try value.encode(to: encoder)
            case .gameCenterGroup(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSet(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboard(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
