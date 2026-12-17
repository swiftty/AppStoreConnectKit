import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityVersionsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterActivityVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterActivityVersion],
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

extension GameCenterActivityVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterActivity(GameCenterActivity)

        case gameCenterActivityImage(GameCenterActivityImage)

        case gameCenterActivityLocalization(GameCenterActivityLocalization)

        case gameCenterActivityVersionRelease(GameCenterActivityVersionRelease)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterActivity(try GameCenterActivity(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivityImage(try GameCenterActivityImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivityLocalization(try GameCenterActivityLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivityVersionRelease(try GameCenterActivityVersionRelease(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterActivity(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityImage(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityLocalization(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityVersionRelease(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
