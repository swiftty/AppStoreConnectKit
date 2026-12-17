import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionsResponse: Hashable, Codable, Sendable {
    public var data: [AppStoreVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppStoreVersion],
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

extension AppStoreVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case alternativeDistributionPackage(AlternativeDistributionPackage)

        case appClipDefaultExperience(AppClipDefaultExperience)

        case appStoreReviewDetail(AppStoreReviewDetail)

        case appStoreVersionExperiment(AppStoreVersionExperiment)

        case appStoreVersionLocalization(AppStoreVersionLocalization)

        case appStoreVersionPhasedRelease(AppStoreVersionPhasedRelease)

        case appStoreVersionSubmission(AppStoreVersionSubmission)

        case app(App)

        case build(Build)

        case gameCenterAppVersion(GameCenterAppVersion)

        case routingAppCoverage(RoutingAppCoverage)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .alternativeDistributionPackage(try AlternativeDistributionPackage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClipDefaultExperience(try AppClipDefaultExperience(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreReviewDetail(try AppStoreReviewDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionExperiment(try AppStoreVersionExperiment(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionLocalization(try AppStoreVersionLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionPhasedRelease(try AppStoreVersionPhasedRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionSubmission(try AppStoreVersionSubmission(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .build(try Build(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAppVersion(try GameCenterAppVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .routingAppCoverage(try RoutingAppCoverage(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .alternativeDistributionPackage(let value):
                try value.encode(to: encoder)
            case .appClipDefaultExperience(let value):
                try value.encode(to: encoder)
            case .appStoreReviewDetail(let value):
                try value.encode(to: encoder)
            case .appStoreVersionExperiment(let value):
                try value.encode(to: encoder)
            case .appStoreVersionLocalization(let value):
                try value.encode(to: encoder)
            case .appStoreVersionPhasedRelease(let value):
                try value.encode(to: encoder)
            case .appStoreVersionSubmission(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            case .gameCenterAppVersion(let value):
                try value.encode(to: encoder)
            case .routingAppCoverage(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
