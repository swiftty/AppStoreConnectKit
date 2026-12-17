import Foundation
import AppStoreConnectKit_Core

public struct AppCustomProductPageLocalizationResponse: Hashable, Codable, Sendable {
    public var data: AppCustomProductPageLocalization

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppCustomProductPageLocalization,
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

extension AppCustomProductPageLocalizationResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appAssetLibraryPlacement(AppAssetLibraryPlacement)

        case appCustomProductPageVersion(AppCustomProductPageVersion)

        case appKeyword(AppKeyword)

        case appPreviewSet(AppPreviewSet)

        case appScreenshotSet(AppScreenshotSet)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryPlacement(try AppAssetLibraryPlacement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCustomProductPageVersion(try AppCustomProductPageVersion(from: decoder))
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
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appAssetLibraryPlacement(let value):
                try value.encode(to: encoder)
            case .appCustomProductPageVersion(let value):
                try value.encode(to: encoder)
            case .appKeyword(let value):
                try value.encode(to: encoder)
            case .appPreviewSet(let value):
                try value.encode(to: encoder)
            case .appScreenshotSet(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
