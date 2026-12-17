import Foundation
import AppStoreConnectKit_Core

public struct AlternativeDistributionPackageVersionsResponse: Hashable, Codable, Sendable {
    public var data: [AlternativeDistributionPackageVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AlternativeDistributionPackageVersion],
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

extension AlternativeDistributionPackageVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case alternativeDistributionPackageDelta(AlternativeDistributionPackageDelta)

        case alternativeDistributionPackageVariant(AlternativeDistributionPackageVariant)

        case alternativeDistributionPackage(AlternativeDistributionPackage)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .alternativeDistributionPackageDelta(try AlternativeDistributionPackageDelta(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .alternativeDistributionPackageVariant(try AlternativeDistributionPackageVariant(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .alternativeDistributionPackage(try AlternativeDistributionPackage(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .alternativeDistributionPackageDelta(let value):
                try value.encode(to: encoder)
            case .alternativeDistributionPackageVariant(let value):
                try value.encode(to: encoder)
            case .alternativeDistributionPackage(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
