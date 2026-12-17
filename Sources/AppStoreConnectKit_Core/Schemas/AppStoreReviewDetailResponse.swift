import Foundation

public struct AppStoreReviewDetailResponse: Hashable, Codable, Sendable {
    public var data: AppStoreReviewDetail

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppStoreReviewDetail,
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

extension AppStoreReviewDetailResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appStoreReviewAttachment(AppStoreReviewAttachment)

        case appStoreVersion(AppStoreVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appStoreReviewAttachment(try AppStoreReviewAttachment(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appStoreReviewAttachment(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
