import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAppVersionsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterAppVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterAppVersion],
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

extension GameCenterAppVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appStoreVersion(AppStoreVersion)

        case gameCenterAppVersion(GameCenterAppVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAppVersion(try GameCenterAppVersion(from: decoder))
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
            case .gameCenterAppVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
