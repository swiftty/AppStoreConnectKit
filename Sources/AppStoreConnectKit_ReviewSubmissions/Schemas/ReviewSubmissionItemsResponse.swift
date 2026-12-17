import Foundation
import AppStoreConnectKit_Core

public struct ReviewSubmissionItemsResponse: Hashable, Codable, Sendable {
    public var data: [ReviewSubmissionItem]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [ReviewSubmissionItem],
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

extension ReviewSubmissionItemsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appAssetLibraryImage(AppAssetLibraryImage)

        case appAssetLibraryVideo(AppAssetLibraryVideo)

        case appCustomProductPageVersion(AppCustomProductPageVersion)

        case appEvent(AppEvent)

        case appStoreVersionExperiment(AppStoreVersionExperiment)

        case appStoreVersion(AppStoreVersion)

        case backgroundAssetVersion(BackgroundAssetVersion)

        case gameCenterAchievementVersionV2(GameCenterAchievementVersionV2)

        case gameCenterActivityVersion(GameCenterActivityVersion)

        case gameCenterChallengeVersion(GameCenterChallengeVersion)

        case gameCenterLeaderboardSetVersionV2(GameCenterLeaderboardSetVersionV2)

        case gameCenterLeaderboardVersionV2(GameCenterLeaderboardVersionV2)

        case inAppPurchaseVersion(InAppPurchaseVersion)

        case retentionMessageVersion(RetentionMessageVersion)

        case subscriptionGroupVersion(SubscriptionGroupVersion)

        case subscriptionVersion(SubscriptionVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryImage(try AppAssetLibraryImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideo(try AppAssetLibraryVideo(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCustomProductPageVersion(try AppCustomProductPageVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEvent(try AppEvent(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionExperiment(try AppStoreVersionExperiment(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .backgroundAssetVersion(try BackgroundAssetVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterAchievementVersionV2(try GameCenterAchievementVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterActivityVersion(try GameCenterActivityVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallengeVersion(try GameCenterChallengeVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSetVersionV2(try GameCenterLeaderboardSetVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardVersionV2(try GameCenterLeaderboardVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseVersion(try InAppPurchaseVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionMessageVersion(try RetentionMessageVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionGroupVersion(try SubscriptionGroupVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionVersion(try SubscriptionVersion(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appAssetLibraryImage(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideo(let value):
                try value.encode(to: encoder)
            case .appCustomProductPageVersion(let value):
                try value.encode(to: encoder)
            case .appEvent(let value):
                try value.encode(to: encoder)
            case .appStoreVersionExperiment(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            case .backgroundAssetVersion(let value):
                try value.encode(to: encoder)
            case .gameCenterAchievementVersionV2(let value):
                try value.encode(to: encoder)
            case .gameCenterActivityVersion(let value):
                try value.encode(to: encoder)
            case .gameCenterChallengeVersion(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetVersionV2(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardVersionV2(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseVersion(let value):
                try value.encode(to: encoder)
            case .retentionMessageVersion(let value):
                try value.encode(to: encoder)
            case .subscriptionGroupVersion(let value):
                try value.encode(to: encoder)
            case .subscriptionVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
