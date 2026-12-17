import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementLocalizationResponse: Hashable, Codable, Sendable {
    public var data: GameCenterAchievementLocalization

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: GameCenterAchievementLocalization,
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

extension GameCenterAchievementLocalizationResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterAchievementImage(GameCenterAchievementImage)

        case gameCenterAchievement(GameCenterAchievement)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterAchievementImage(try GameCenterAchievementImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAchievement(try GameCenterAchievement(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterAchievementImage(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievement(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
