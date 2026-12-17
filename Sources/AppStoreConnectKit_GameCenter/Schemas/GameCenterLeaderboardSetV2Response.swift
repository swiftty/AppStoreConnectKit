import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetV2Response: Hashable, Codable, Sendable {
    public var data: GameCenterLeaderboardSetV2

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: GameCenterLeaderboardSetV2,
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

extension GameCenterLeaderboardSetV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterDetail(GameCenterDetail)

        case gameCenterGroup(GameCenterGroup)

        case gameCenterLeaderboardSetVersionV2(GameCenterLeaderboardSetVersionV2)

        case gameCenterLeaderboardV2(GameCenterLeaderboardV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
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
                    return .gameCenterLeaderboardSetVersionV2(try GameCenterLeaderboardSetVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardV2(try GameCenterLeaderboardV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterDetail(let value):
                try value.encode(to: encoder)
            case .gameCenterGroup(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetVersionV2(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
