import Foundation
import AppStoreConnectKit_Core

public struct AppPriceScheduleResponse: Hashable, Codable, Sendable {
    public var data: AppPriceSchedule

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppPriceSchedule,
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

extension AppPriceScheduleResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appPriceV2(AppPriceV2)

        case app(App)

        case territory(Territory)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appPriceV2(try AppPriceV2(from: decoder))
                } catch {
                    lastError = error
                }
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
            case .appPriceV2(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            case .territory(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
