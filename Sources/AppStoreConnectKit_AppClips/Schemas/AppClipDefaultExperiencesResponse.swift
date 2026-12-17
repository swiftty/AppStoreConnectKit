import Foundation
import AppStoreConnectKit_Core

public struct AppClipDefaultExperiencesResponse: Hashable, Codable, Sendable {
    public var data: [AppClipDefaultExperience]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppClipDefaultExperience],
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

extension AppClipDefaultExperiencesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appClipAppStoreReviewDetail(AppClipAppStoreReviewDetail)

        case appClipDefaultExperienceLocalization(AppClipDefaultExperienceLocalization)

        case appClip(AppClip)

        case appStoreVersion(AppStoreVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appClipAppStoreReviewDetail(try AppClipAppStoreReviewDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClipDefaultExperienceLocalization(try AppClipDefaultExperienceLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClip(try AppClip(from: decoder))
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
            case .appClipAppStoreReviewDetail(let value):
                try value.encode(to: encoder)
            case .appClipDefaultExperienceLocalization(let value):
                try value.encode(to: encoder)
            case .appClip(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
