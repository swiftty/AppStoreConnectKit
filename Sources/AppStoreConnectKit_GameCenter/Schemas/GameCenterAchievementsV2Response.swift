import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterAchievementV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterAchievementV2],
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

extension GameCenterAchievementsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievementVersionV2(GameCenterAchievementVersionV2)

        case gameCenterActivity(GameCenterActivity)

        case gameCenterDetail(GameCenterDetail)

        case gameCenterGroup(GameCenterGroup)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievementVersionV2(try GameCenterAchievementVersionV2(from: decoder))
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
            case .gameCenterAchievementVersionV2(let value):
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
