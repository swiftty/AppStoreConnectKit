import Foundation
import AppStoreConnectKit_Core

public struct AppCustomProductPagesResponse: Hashable, Codable, Sendable {
    public var data: [AppCustomProductPage]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppCustomProductPage],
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

extension AppCustomProductPagesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appCustomProductPageLocalization(AppCustomProductPageLocalization)

        case appCustomProductPageVersion(AppCustomProductPageVersion)

        case app(App)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appCustomProductPageLocalization(try AppCustomProductPageLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCustomProductPageVersion(try AppCustomProductPageVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appCustomProductPageLocalization(let value):
                try value.encode(to: encoder)
            case .appCustomProductPageVersion(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
