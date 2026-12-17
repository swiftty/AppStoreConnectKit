import Foundation
import AppStoreConnectKit_Core

public struct AppClipDefaultExperienceLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [AppClipDefaultExperienceLocalization]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppClipDefaultExperienceLocalization],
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

extension AppClipDefaultExperienceLocalizationsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appClipDefaultExperience(AppClipDefaultExperience)

        case appClipHeaderImage(AppClipHeaderImage)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appClipDefaultExperience(try AppClipDefaultExperience(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClipHeaderImage(try AppClipHeaderImage(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appClipDefaultExperience(let value):
                try value.encode(to: encoder)
            case .appClipHeaderImage(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
