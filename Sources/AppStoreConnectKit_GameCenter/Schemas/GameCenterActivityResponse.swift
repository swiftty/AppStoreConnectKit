import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityResponse: Hashable, Codable, Sendable {
    public var data: GameCenterActivity

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: GameCenterActivity,
        included: [Included]? = nil,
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

extension GameCenterActivityResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievement(GameCenterAchievement)

        case gameCenterActivityVersion(GameCenterActivityVersion)

        case gameCenterDetail(GameCenterDetail)

        case gameCenterGroup(GameCenterGroup)

        case gameCenterLeaderboard(GameCenterLeaderboard)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievement(try GameCenterAchievement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivityVersion(try GameCenterActivityVersion(from: decoder))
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
            case .gameCenterAchievement(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityVersion(let value):
                try value.encode(to: encoder)
            case .gameCenterDetail(let value):
                try value.encode(to: encoder)
            case .gameCenterGroup(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboard(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
