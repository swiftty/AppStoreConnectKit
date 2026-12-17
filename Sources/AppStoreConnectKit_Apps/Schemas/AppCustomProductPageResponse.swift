import Foundation
import AppStoreConnectKit_Core

public struct AppCustomProductPageResponse: Hashable, Codable, Sendable {
    public var data: AppCustomProductPage

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppCustomProductPage,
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

extension AppCustomProductPageResponse {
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
