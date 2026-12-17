import Foundation
import AppStoreConnectKit_Core

public struct AppsResponse: Hashable, Codable, Sendable {
    public var data: [App]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [App],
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

extension AppsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case androidToIosAppMappingDetail(AndroidToIosAppMappingDetail)

        case appClip(AppClip)

        case appCustomProductPage(AppCustomProductPage)

        case appEncryptionDeclaration(AppEncryptionDeclaration)

        case appEvent(AppEvent)

        case appInfo(AppInfo)

        case appStoreVersionExperimentV2(AppStoreVersionExperimentV2)

        case appStoreVersion(AppStoreVersion)

        case betaAppLocalization(BetaAppLocalization)

        case betaAppReviewDetail(BetaAppReviewDetail)

        case betaGroup(BetaGroup)

        case betaLicenseAgreement(BetaLicenseAgreement)

        case buildIcon(BuildIcon)

        case build(Build)

        case ciProduct(CiProduct)

        case endUserLicenseAgreement(EndUserLicenseAgreement)

        case gameCenterDetail(GameCenterDetail)

        case gameCenterEnabledVersion(GameCenterEnabledVersion)

        case inAppPurchase(InAppPurchase)

        case prereleaseVersion(PrereleaseVersion)

        case promotedPurchase(PromotedPurchase)

        case retentionMessage(RetentionMessage)

        case reviewSubmission(ReviewSubmission)

        case subscriptionGracePeriod(SubscriptionGracePeriod)

        case subscriptionGroup(SubscriptionGroup)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .androidToIosAppMappingDetail(try AndroidToIosAppMappingDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClip(try AppClip(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCustomProductPage(try AppCustomProductPage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEncryptionDeclaration(try AppEncryptionDeclaration(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEvent(try AppEvent(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appInfo(try AppInfo(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionExperimentV2(try AppStoreVersionExperimentV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaAppLocalization(try BetaAppLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaAppReviewDetail(try BetaAppReviewDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaGroup(try BetaGroup(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaLicenseAgreement(try BetaLicenseAgreement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .buildIcon(try BuildIcon(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .build(try Build(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .ciProduct(try CiProduct(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .endUserLicenseAgreement(try EndUserLicenseAgreement(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterDetail(try GameCenterDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterEnabledVersion(try GameCenterEnabledVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchase(try InAppPurchase(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .prereleaseVersion(try PrereleaseVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .promotedPurchase(try PromotedPurchase(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionMessage(try RetentionMessage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .reviewSubmission(try ReviewSubmission(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionGracePeriod(try SubscriptionGracePeriod(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionGroup(try SubscriptionGroup(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .androidToIosAppMappingDetail(let value):
                try value.encode(to: encoder)
            case .appClip(let value):
                try value.encode(to: encoder)
            case .appCustomProductPage(let value):
                try value.encode(to: encoder)
            case .appEncryptionDeclaration(let value):
                try value.encode(to: encoder)
            case .appEvent(let value):
                try value.encode(to: encoder)
            case .appInfo(let value):
                try value.encode(to: encoder)
            case .appStoreVersionExperimentV2(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            case .betaAppLocalization(let value):
                try value.encode(to: encoder)
            case .betaAppReviewDetail(let value):
                try value.encode(to: encoder)
            case .betaGroup(let value):
                try value.encode(to: encoder)
            case .betaLicenseAgreement(let value):
                try value.encode(to: encoder)
            case .buildIcon(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            case .ciProduct(let value):
                try value.encode(to: encoder)
            case .endUserLicenseAgreement(let value):
                try value.encode(to: encoder)
            case .gameCenterDetail(let value):
                try value.encode(to: encoder)
            case .gameCenterEnabledVersion(let value):
                try value.encode(to: encoder)
            case .inAppPurchase(let value):
                try value.encode(to: encoder)
            case .prereleaseVersion(let value):
                try value.encode(to: encoder)
            case .promotedPurchase(let value):
                try value.encode(to: encoder)
            case .retentionMessage(let value):
                try value.encode(to: encoder)
            case .reviewSubmission(let value):
                try value.encode(to: encoder)
            case .subscriptionGracePeriod(let value):
                try value.encode(to: encoder)
            case .subscriptionGroup(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
