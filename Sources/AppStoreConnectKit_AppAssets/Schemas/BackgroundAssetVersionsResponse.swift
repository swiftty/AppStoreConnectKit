import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionsResponse: Hashable, Codable, Sendable {
    public var data: [BackgroundAssetVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BackgroundAssetVersion],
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

extension BackgroundAssetVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case backgroundAssetUploadFile(BackgroundAssetUploadFile)

        case backgroundAssetVersionAppStoreRelease(BackgroundAssetVersionAppStoreRelease)

        case backgroundAssetVersionExternalBetaRelease(BackgroundAssetVersionExternalBetaRelease)

        case backgroundAssetVersionInternalBetaRelease(BackgroundAssetVersionInternalBetaRelease)

        case backgroundAsset(BackgroundAsset)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .backgroundAssetUploadFile(try BackgroundAssetUploadFile(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .backgroundAssetVersionAppStoreRelease(try BackgroundAssetVersionAppStoreRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .backgroundAssetVersionExternalBetaRelease(try BackgroundAssetVersionExternalBetaRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .backgroundAssetVersionInternalBetaRelease(try BackgroundAssetVersionInternalBetaRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .backgroundAsset(try BackgroundAsset(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .backgroundAssetUploadFile(let value):
                try value.encode(to: encoder)
            case .backgroundAssetVersionAppStoreRelease(let value):
                try value.encode(to: encoder)
            case .backgroundAssetVersionExternalBetaRelease(let value):
                try value.encode(to: encoder)
            case .backgroundAssetVersionInternalBetaRelease(let value):
                try value.encode(to: encoder)
            case .backgroundAsset(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
