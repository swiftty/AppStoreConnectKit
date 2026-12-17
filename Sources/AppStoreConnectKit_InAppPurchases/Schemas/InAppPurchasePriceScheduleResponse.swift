import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchasePriceScheduleResponse: Hashable, Codable, Sendable {
    public var data: InAppPurchasePriceSchedule

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: InAppPurchasePriceSchedule,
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

extension InAppPurchasePriceScheduleResponse {
    public enum Included: Hashable, Codable, Sendable {
        case inAppPurchasePrice(InAppPurchasePrice)

        case territory(Territory)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .inAppPurchasePrice(try InAppPurchasePrice(from: decoder))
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
            case .inAppPurchasePrice(let value):
                try value.encode(to: encoder)
            case .territory(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
