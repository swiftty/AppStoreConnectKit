import Foundation
import AppStoreConnectKit_Core

public struct AppEventLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [AppEventLocalization]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppEventLocalization],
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

extension AppEventLocalizationsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appAssetLibraryPlacement(AppAssetLibraryPlacement)

        case appEventScreenshot(AppEventScreenshot)

        case appEventVideoClip(AppEventVideoClip)

        case appEvent(AppEvent)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryPlacement(try AppAssetLibraryPlacement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEventScreenshot(try AppEventScreenshot(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEventVideoClip(try AppEventVideoClip(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEvent(try AppEvent(from: decoder))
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
            case .appEventScreenshot(let value):
                try value.encode(to: encoder)
            case .appEventVideoClip(let value):
                try value.encode(to: encoder)
            case .appEvent(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
