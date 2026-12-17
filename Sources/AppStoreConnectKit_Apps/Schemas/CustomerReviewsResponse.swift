import Foundation
import AppStoreConnectKit_Core

public struct CustomerReviewsResponse: Hashable, Codable, Sendable {
    public var data: [CustomerReview]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [CustomerReview],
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

extension CustomerReviewsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case customerReviewResponseV1(CustomerReviewResponseV1)

        case territory(Territory)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .customerReviewResponseV1(try CustomerReviewResponseV1(from: decoder))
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
            case .customerReviewResponseV1(let value):
                try value.encode(to: encoder)
            case .territory(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
