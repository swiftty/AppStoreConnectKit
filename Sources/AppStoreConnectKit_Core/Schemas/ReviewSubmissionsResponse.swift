import Foundation

public struct ReviewSubmissionsResponse: Hashable, Codable, Sendable {
    public var data: [ReviewSubmission]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [ReviewSubmission],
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

extension ReviewSubmissionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case `actor`(Actor)

        case appStoreVersion(AppStoreVersion)

        case app(App)

        case reviewSubmissionItem(ReviewSubmissionItem)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .`actor`(try Actor(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .reviewSubmissionItem(try ReviewSubmissionItem(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .`actor`(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            case .reviewSubmissionItem(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
