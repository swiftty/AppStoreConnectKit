import Foundation
import AppStoreConnectKit_Core

public struct AppPricePointV3Response: Hashable, Codable, Sendable {
    public var data: AppPricePointV3

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppPricePointV3,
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

extension AppPricePointV3Response {
    public enum Included: Hashable, Codable, Sendable {
        case app(App)

        case territory(Territory)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .territory(try Territory(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .app(let value):
                try value.encode(to: encoder)
            case .territory(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
