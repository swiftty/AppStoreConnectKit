import Foundation

public struct App: Hashable, Codable, Sendable {
    public var type: `Type` = .apps

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .apps,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension App {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var accessibilityUrl: URL?

        public var name: String?

        public var bundleId: String?

        public var sku: String?

        public var primaryLocale: String?

        public var isOrEverWasMadeForKids: Bool?

        public var subscriptionStatusUrl: URL?

        public var subscriptionStatusUrlVersion: SubscriptionStatusUrlVersion?

        public var subscriptionStatusUrlForSandbox: URL?

        public var subscriptionStatusUrlVersionForSandbox: SubscriptionStatusUrlVersion?

        public var contentRightsDeclaration: ContentRightsDeclaration?

        public var streamlinedPurchasingEnabled: Bool?

        public var groupPurchaseInvitationMode: GroupPurchaseInvitationMode?

        public init(
            accessibilityUrl: URL? = nil,
            name: String? = nil,
            bundleId: String? = nil,
            sku: String? = nil,
            primaryLocale: String? = nil,
            isOrEverWasMadeForKids: Bool? = nil,
            subscriptionStatusUrl: URL? = nil,
            subscriptionStatusUrlVersion: SubscriptionStatusUrlVersion? = nil,
            subscriptionStatusUrlForSandbox: URL? = nil,
            subscriptionStatusUrlVersionForSandbox: SubscriptionStatusUrlVersion? = nil,
            contentRightsDeclaration: ContentRightsDeclaration? = nil,
            streamlinedPurchasingEnabled: Bool? = nil,
            groupPurchaseInvitationMode: GroupPurchaseInvitationMode? = nil
        ) {
            self.accessibilityUrl = accessibilityUrl
            self.name = name
            self.bundleId = bundleId
            self.sku = sku
            self.primaryLocale = primaryLocale
            self.isOrEverWasMadeForKids = isOrEverWasMadeForKids
            self.subscriptionStatusUrl = subscriptionStatusUrl
            self.subscriptionStatusUrlVersion = subscriptionStatusUrlVersion
            self.subscriptionStatusUrlForSandbox = subscriptionStatusUrlForSandbox
            self.subscriptionStatusUrlVersionForSandbox = subscriptionStatusUrlVersionForSandbox
            self.contentRightsDeclaration = contentRightsDeclaration
            self.streamlinedPurchasingEnabled = streamlinedPurchasingEnabled
            self.groupPurchaseInvitationMode = groupPurchaseInvitationMode
        }

        private enum CodingKeys: String, CodingKey {
            case accessibilityUrl
            case name
            case bundleId
            case sku
            case primaryLocale
            case isOrEverWasMadeForKids
            case subscriptionStatusUrl
            case subscriptionStatusUrlVersion
            case subscriptionStatusUrlForSandbox
            case subscriptionStatusUrlVersionForSandbox
            case contentRightsDeclaration
            case streamlinedPurchasingEnabled
            case groupPurchaseInvitationMode
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var accessibilityDeclarations: AccessibilityDeclarations?

        public var appEncryptionDeclarations: AppEncryptionDeclarations?

        public var appStoreIcon: AppStoreIcon?

        public var ciProduct: CiProduct?

        public var betaTesters: BetaTesters?

        public var betaGroups: BetaGroups?

        public var appStoreVersions: AppStoreVersions?

        public var appTags: AppTags?

        public var preReleaseVersions: PreReleaseVersions?

        public var betaAppLocalizations: BetaAppLocalizations?

        public var builds: Builds?

        public var betaLicenseAgreement: BetaLicenseAgreement?

        public var betaAppReviewDetail: BetaAppReviewDetail?

        public var appInfos: AppInfos?

        public var appClips: AppClips?

        public var appPricePoints: AppPricePoints?

        public var endUserLicenseAgreement: EndUserLicenseAgreement?

        public var appPriceSchedule: AppPriceSchedule?

        public var appAvailabilityV2: AppAvailabilityV2?

        @available(*, deprecated)
        public var inAppPurchases: InAppPurchases?

        public var subscriptionGroups: SubscriptionGroups?

        public var retentionMessages: RetentionMessages?

        public var gameCenterEnabledVersions: GameCenterEnabledVersions?

        public var performanceOverviews: PerformanceOverviews?

        public var perfPowerMetrics: PerfPowerMetrics?

        public var appCustomProductPages: AppCustomProductPages?

        public var inAppPurchasesV2: InAppPurchasesV2?

        public var promotedPurchases: PromotedPurchases?

        public var appEvents: AppEvents?

        public var reviewSubmissions: ReviewSubmissions?

        public var subscriptionGracePeriod: SubscriptionGracePeriod?

        public var customerReviews: CustomerReviews?

        public var customerReviewSummarizations: CustomerReviewSummarizations?

        public var gameCenterDetail: GameCenterDetail?

        public var appStoreVersionExperimentsV2: AppStoreVersionExperimentsV2?

        public var alternativeDistributionKey: AlternativeDistributionKey?

        public var analyticsReportRequests: AnalyticsReportRequests?

        public var marketplaceSearchDetail: MarketplaceSearchDetail?

        public var buildUploads: BuildUploads?

        public var backgroundAssets: BackgroundAssets?

        public var assetLibrary: AssetLibrary?

        public var betaFeedbackScreenshotSubmissions: BetaFeedbackScreenshotSubmissions?

        public var betaFeedbackCrashSubmissions: BetaFeedbackCrashSubmissions?

        public var searchKeywords: SearchKeywords?

        public var webhooks: Webhooks?

        public var androidToIosAppMappingDetails: AndroidToIosAppMappingDetails?

        public init(
            accessibilityDeclarations: AccessibilityDeclarations? = nil,
            appEncryptionDeclarations: AppEncryptionDeclarations? = nil,
            appStoreIcon: AppStoreIcon? = nil,
            ciProduct: CiProduct? = nil,
            betaTesters: BetaTesters? = nil,
            betaGroups: BetaGroups? = nil,
            appStoreVersions: AppStoreVersions? = nil,
            appTags: AppTags? = nil,
            preReleaseVersions: PreReleaseVersions? = nil,
            betaAppLocalizations: BetaAppLocalizations? = nil,
            builds: Builds? = nil,
            betaLicenseAgreement: BetaLicenseAgreement? = nil,
            betaAppReviewDetail: BetaAppReviewDetail? = nil,
            appInfos: AppInfos? = nil,
            appClips: AppClips? = nil,
            appPricePoints: AppPricePoints? = nil,
            endUserLicenseAgreement: EndUserLicenseAgreement? = nil,
            appPriceSchedule: AppPriceSchedule? = nil,
            appAvailabilityV2: AppAvailabilityV2? = nil,
            inAppPurchases: InAppPurchases? = nil,
            subscriptionGroups: SubscriptionGroups? = nil,
            retentionMessages: RetentionMessages? = nil,
            gameCenterEnabledVersions: GameCenterEnabledVersions? = nil,
            performanceOverviews: PerformanceOverviews? = nil,
            perfPowerMetrics: PerfPowerMetrics? = nil,
            appCustomProductPages: AppCustomProductPages? = nil,
            inAppPurchasesV2: InAppPurchasesV2? = nil,
            promotedPurchases: PromotedPurchases? = nil,
            appEvents: AppEvents? = nil,
            reviewSubmissions: ReviewSubmissions? = nil,
            subscriptionGracePeriod: SubscriptionGracePeriod? = nil,
            customerReviews: CustomerReviews? = nil,
            customerReviewSummarizations: CustomerReviewSummarizations? = nil,
            gameCenterDetail: GameCenterDetail? = nil,
            appStoreVersionExperimentsV2: AppStoreVersionExperimentsV2? = nil,
            alternativeDistributionKey: AlternativeDistributionKey? = nil,
            analyticsReportRequests: AnalyticsReportRequests? = nil,
            marketplaceSearchDetail: MarketplaceSearchDetail? = nil,
            buildUploads: BuildUploads? = nil,
            backgroundAssets: BackgroundAssets? = nil,
            assetLibrary: AssetLibrary? = nil,
            betaFeedbackScreenshotSubmissions: BetaFeedbackScreenshotSubmissions? = nil,
            betaFeedbackCrashSubmissions: BetaFeedbackCrashSubmissions? = nil,
            searchKeywords: SearchKeywords? = nil,
            webhooks: Webhooks? = nil,
            androidToIosAppMappingDetails: AndroidToIosAppMappingDetails? = nil
        ) {
            self.accessibilityDeclarations = accessibilityDeclarations
            self.appEncryptionDeclarations = appEncryptionDeclarations
            self.appStoreIcon = appStoreIcon
            self.ciProduct = ciProduct
            self.betaTesters = betaTesters
            self.betaGroups = betaGroups
            self.appStoreVersions = appStoreVersions
            self.appTags = appTags
            self.preReleaseVersions = preReleaseVersions
            self.betaAppLocalizations = betaAppLocalizations
            self.builds = builds
            self.betaLicenseAgreement = betaLicenseAgreement
            self.betaAppReviewDetail = betaAppReviewDetail
            self.appInfos = appInfos
            self.appClips = appClips
            self.appPricePoints = appPricePoints
            self.endUserLicenseAgreement = endUserLicenseAgreement
            self.appPriceSchedule = appPriceSchedule
            self.appAvailabilityV2 = appAvailabilityV2
            self.inAppPurchases = inAppPurchases
            self.subscriptionGroups = subscriptionGroups
            self.retentionMessages = retentionMessages
            self.gameCenterEnabledVersions = gameCenterEnabledVersions
            self.performanceOverviews = performanceOverviews
            self.perfPowerMetrics = perfPowerMetrics
            self.appCustomProductPages = appCustomProductPages
            self.inAppPurchasesV2 = inAppPurchasesV2
            self.promotedPurchases = promotedPurchases
            self.appEvents = appEvents
            self.reviewSubmissions = reviewSubmissions
            self.subscriptionGracePeriod = subscriptionGracePeriod
            self.customerReviews = customerReviews
            self.customerReviewSummarizations = customerReviewSummarizations
            self.gameCenterDetail = gameCenterDetail
            self.appStoreVersionExperimentsV2 = appStoreVersionExperimentsV2
            self.alternativeDistributionKey = alternativeDistributionKey
            self.analyticsReportRequests = analyticsReportRequests
            self.marketplaceSearchDetail = marketplaceSearchDetail
            self.buildUploads = buildUploads
            self.backgroundAssets = backgroundAssets
            self.assetLibrary = assetLibrary
            self.betaFeedbackScreenshotSubmissions = betaFeedbackScreenshotSubmissions
            self.betaFeedbackCrashSubmissions = betaFeedbackCrashSubmissions
            self.searchKeywords = searchKeywords
            self.webhooks = webhooks
            self.androidToIosAppMappingDetails = androidToIosAppMappingDetails
        }

        private enum CodingKeys: String, CodingKey {
            case accessibilityDeclarations
            case appEncryptionDeclarations
            case appStoreIcon
            case ciProduct
            case betaTesters
            case betaGroups
            case appStoreVersions
            case appTags
            case preReleaseVersions
            case betaAppLocalizations
            case builds
            case betaLicenseAgreement
            case betaAppReviewDetail
            case appInfos
            case appClips
            case appPricePoints
            case endUserLicenseAgreement
            case appPriceSchedule
            case appAvailabilityV2
            case inAppPurchases
            case subscriptionGroups
            case retentionMessages
            case gameCenterEnabledVersions
            case performanceOverviews
            case perfPowerMetrics
            case appCustomProductPages
            case inAppPurchasesV2
            case promotedPurchases
            case appEvents
            case reviewSubmissions
            case subscriptionGracePeriod
            case customerReviews
            case customerReviewSummarizations
            case gameCenterDetail
            case appStoreVersionExperimentsV2
            case alternativeDistributionKey
            case analyticsReportRequests
            case marketplaceSearchDetail
            case buildUploads
            case backgroundAssets
            case assetLibrary
            case betaFeedbackScreenshotSubmissions
            case betaFeedbackCrashSubmissions
            case searchKeywords
            case webhooks
            case androidToIosAppMappingDetails
        }
    }
}

extension App.Attributes {
    public struct ContentRightsDeclaration: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var doesNotUseThirdPartyContent: Self { Self(rawValue: "DOES_NOT_USE_THIRD_PARTY_CONTENT") }
        public static var usesThirdPartyContent: Self { Self(rawValue: "USES_THIRD_PARTY_CONTENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct GroupPurchaseInvitationMode: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appleHosted: Self { Self(rawValue: "APPLE_HOSTED") }
        public static var developerHosted: Self { Self(rawValue: "DEVELOPER_HOSTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension App.Relationships {
    public struct AccessibilityDeclarations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AppEncryptionDeclarations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppStoreIcon: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct CiProduct: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct BetaTesters: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct BetaGroups: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppStoreVersions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppTags: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct PreReleaseVersions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct BetaAppLocalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct Builds: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct BetaLicenseAgreement: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct BetaAppReviewDetail: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppInfos: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppClips: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppPricePoints: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct EndUserLicenseAgreement: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppPriceSchedule: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AppAvailabilityV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct InAppPurchases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct SubscriptionGroups: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct RetentionMessages: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterEnabledVersions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct PerformanceOverviews: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct PerfPowerMetrics: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AppCustomProductPages: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct InAppPurchasesV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct PromotedPurchases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppEvents: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct ReviewSubmissions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct SubscriptionGracePeriod: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct CustomerReviews: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct CustomerReviewSummarizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppStoreVersionExperimentsV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AlternativeDistributionKey: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AnalyticsReportRequests: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct MarketplaceSearchDetail: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct BuildUploads: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct BackgroundAssets: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AssetLibrary: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct BetaFeedbackScreenshotSubmissions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct BetaFeedbackCrashSubmissions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct SearchKeywords: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct Webhooks: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AndroidToIosAppMappingDetails: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension App.Relationships.AppEncryptionDeclarations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarations

        public var id: String

        public init(
            type: `Type` = .appEncryptionDeclarations,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppEncryptionDeclarations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }
}

extension App.Relationships.AppStoreIcon {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildIcons

        public var id: String

        public init(
            type: `Type` = .buildIcons,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppStoreIcon.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildIcons
    }
}

extension App.Relationships.CiProduct {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciProducts

        public var id: String

        public init(
            type: `Type` = .ciProducts,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.CiProduct.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciProducts
    }
}

extension App.Relationships.BetaGroups {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var id: String

        public init(
            type: `Type` = .betaGroups,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.BetaGroups.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }
}

extension App.Relationships.AppStoreVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppStoreVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension App.Relationships.PreReleaseVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .preReleaseVersions

        public var id: String

        public init(
            type: `Type` = .preReleaseVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.PreReleaseVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case preReleaseVersions
    }
}

extension App.Relationships.BetaAppLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppLocalizations

        public var id: String

        public init(
            type: `Type` = .betaAppLocalizations,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.BetaAppLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppLocalizations
    }
}

extension App.Relationships.Builds {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension App.Relationships.BetaLicenseAgreement {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaLicenseAgreements

        public var id: String

        public init(
            type: `Type` = .betaLicenseAgreements,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.BetaLicenseAgreement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaLicenseAgreements
    }
}

extension App.Relationships.BetaAppReviewDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppReviewDetails

        public var id: String

        public init(
            type: `Type` = .betaAppReviewDetails,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.BetaAppReviewDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppReviewDetails
    }
}

extension App.Relationships.AppInfos {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appInfos

        public var id: String

        public init(
            type: `Type` = .appInfos,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppInfos.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfos
    }
}

extension App.Relationships.AppClips {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClips

        public var id: String

        public init(
            type: `Type` = .appClips,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppClips.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClips
    }
}

extension App.Relationships.EndUserLicenseAgreement {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .endUserLicenseAgreements

        public var id: String

        public init(
            type: `Type` = .endUserLicenseAgreements,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.EndUserLicenseAgreement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case endUserLicenseAgreements
    }
}

extension App.Relationships.InAppPurchases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.InAppPurchases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension App.Relationships.SubscriptionGroups {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroups

        public var id: String

        public init(
            type: `Type` = .subscriptionGroups,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.SubscriptionGroups.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}

extension App.Relationships.RetentionMessages {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessages

        public var id: String

        public init(
            type: `Type` = .retentionMessages,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.RetentionMessages.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}

extension App.Relationships.GameCenterEnabledVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterEnabledVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterEnabledVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.GameCenterEnabledVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterEnabledVersions
    }
}

extension App.Relationships.AppCustomProductPages {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPages

        public var id: String

        public init(
            type: `Type` = .appCustomProductPages,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppCustomProductPages.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }
}

extension App.Relationships.InAppPurchasesV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.InAppPurchasesV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension App.Relationships.PromotedPurchases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .promotedPurchases

        public var id: String

        public init(
            type: `Type` = .promotedPurchases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.PromotedPurchases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }
}

extension App.Relationships.AppEvents {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEvents

        public var id: String

        public init(
            type: `Type` = .appEvents,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppEvents.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension App.Relationships.ReviewSubmissions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .reviewSubmissions

        public var id: String

        public init(
            type: `Type` = .reviewSubmissions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.ReviewSubmissions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissions
    }
}

extension App.Relationships.SubscriptionGracePeriod {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGracePeriods

        public var id: String

        public init(
            type: `Type` = .subscriptionGracePeriods,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.SubscriptionGracePeriod.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGracePeriods
    }
}

extension App.Relationships.GameCenterDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetails

        public var id: String

        public init(
            type: `Type` = .gameCenterDetails,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension App.Relationships.AppStoreVersionExperimentsV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperiments,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AppStoreVersionExperimentsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension App.Relationships.AndroidToIosAppMappingDetails {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .androidToIosAppMappingDetails

        public var id: String

        public init(
            type: `Type` = .androidToIosAppMappingDetails,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension App.Relationships.AndroidToIosAppMappingDetails.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case androidToIosAppMappingDetails
    }
}
