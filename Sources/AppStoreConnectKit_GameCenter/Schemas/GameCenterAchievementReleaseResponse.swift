import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementReleaseResponse: Hashable, Codable, Sendable {
    public var data: GameCenterAchievementRelease

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: GameCenterAchievementRelease,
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

extension GameCenterAchievementReleaseResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievement(GameCenterAchievement)

        case gameCenterDetail(GameCenterDetail)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievement(try GameCenterAchievement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterDetail(try GameCenterDetail(from: decoder))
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
            case .gameCenterDetail(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
