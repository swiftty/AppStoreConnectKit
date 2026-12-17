import Foundation
import AppStoreConnectKit_Core

public struct RetentionMessageVersionsResponse: Hashable, Codable, Sendable {
    public var data: [RetentionMessageVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [RetentionMessageVersion],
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

extension RetentionMessageVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appAssetLibraryPlacement(AppAssetLibraryPlacement)

        case retentionMessageLocalization(RetentionMessageLocalization)

        case retentionMessage(RetentionMessage)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryPlacement(try AppAssetLibraryPlacement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionMessageLocalization(try RetentionMessageLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionMessage(try RetentionMessage(from: decoder))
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
            case .retentionMessageLocalization(let value):
                try value.encode(to: encoder)
            case .retentionMessage(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
