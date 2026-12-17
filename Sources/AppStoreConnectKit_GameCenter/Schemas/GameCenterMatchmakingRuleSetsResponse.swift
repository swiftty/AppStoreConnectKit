import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRuleSetsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterMatchmakingRuleSet]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterMatchmakingRuleSet],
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

extension GameCenterMatchmakingRuleSetsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterMatchmakingQueue(GameCenterMatchmakingQueue)

        case gameCenterMatchmakingRule(GameCenterMatchmakingRule)

        case gameCenterMatchmakingTeam(GameCenterMatchmakingTeam)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterMatchmakingQueue(try GameCenterMatchmakingQueue(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterMatchmakingRule(try GameCenterMatchmakingRule(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterMatchmakingTeam(try GameCenterMatchmakingTeam(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterMatchmakingQueue(let value):
                try value.encode(to: encoder)
            case .gameCenterMatchmakingRule(let value):
                try value.encode(to: encoder)
            case .gameCenterMatchmakingTeam(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
