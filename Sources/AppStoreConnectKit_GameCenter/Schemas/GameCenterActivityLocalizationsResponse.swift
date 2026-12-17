import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterActivityLocalization]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterActivityLocalization],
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

extension GameCenterActivityLocalizationsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterActivityImage(GameCenterActivityImage)

        case gameCenterActivityVersion(GameCenterActivityVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterActivityImage(try GameCenterActivityImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivityVersion(try GameCenterActivityVersion(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterActivityImage(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
