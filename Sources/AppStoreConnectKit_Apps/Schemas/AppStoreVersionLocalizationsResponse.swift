import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [AppStoreVersionLocalization]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppStoreVersionLocalization],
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

extension AppStoreVersionLocalizationsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appAssetLibraryPlacement(AppAssetLibraryPlacement)

        case appKeyword(AppKeyword)

        case appPreviewSet(AppPreviewSet)

        case appScreenshotSet(AppScreenshotSet)

        case appStoreVersion(AppStoreVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryPlacement(try AppAssetLibraryPlacement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appKeyword(try AppKeyword(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appPreviewSet(try AppPreviewSet(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appScreenshotSet(try AppScreenshotSet(from: decoder))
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
            case .appAssetLibraryPlacement(let value):
                try value.encode(to: encoder)
            case .appKeyword(let value):
                try value.encode(to: encoder)
            case .appPreviewSet(let value):
                try value.encode(to: encoder)
            case .appScreenshotSet(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
