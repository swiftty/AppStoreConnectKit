import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsGetCollection: Endpoint {
    public typealias Response = AppsResponse

    public var path: String {
        return "/v1/apps"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[name]", value: parameters.filter[.name]?.joined(separator: ",")),
            URLQueryItem(name: "filter[bundleId]", value: parameters.filter[.bundleId]?.joined(separator: ",")),
            URLQueryItem(name: "filter[sku]", value: parameters.filter[.sku]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersions.appStoreState]", value: parameters.filter[.appStoreVersionsAppStoreState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersions.platform]", value: parameters.filter[.appStoreVersionsPlatform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersions.appVersionState]", value: parameters.filter[.appStoreVersionsAppVersionState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[reviewSubmissions.state]", value: parameters.filter[.reviewSubmissionsState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[reviewSubmissions.platform]", value: parameters.filter[.reviewSubmissionsPlatform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersions]", value: parameters.filter[.appStoreVersions]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "exists[gameCenterEnabledVersions]", value: parameters.exists[.gameCenterEnabledVersions].map { String(describing: $0) }),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEncryptionDeclarations]", value: parameters.fields[.appEncryptionDeclarations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[buildIcons]", value: parameters.fields[.buildIcons]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciProducts]", value: parameters.fields[.ciProducts]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaGroups]", value: parameters.fields[.betaGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[preReleaseVersions]", value: parameters.fields[.preReleaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaAppLocalizations]", value: parameters.fields[.betaAppLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaLicenseAgreements]", value: parameters.fields[.betaLicenseAgreements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaAppReviewDetails]", value: parameters.fields[.betaAppReviewDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appInfos]", value: parameters.fields[.appInfos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClips]", value: parameters.fields[.appClips]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[endUserLicenseAgreements]", value: parameters.fields[.endUserLicenseAgreements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchases]", value: parameters.fields[.inAppPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroups]", value: parameters.fields[.subscriptionGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionMessages]", value: parameters.fields[.retentionMessages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterEnabledVersions]", value: parameters.fields[.gameCenterEnabledVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPages]", value: parameters.fields[.appCustomProductPages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[promotedPurchases]", value: parameters.fields[.promotedPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEvents]", value: parameters.fields[.appEvents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[reviewSubmissions]", value: parameters.fields[.reviewSubmissions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGracePeriods]", value: parameters.fields[.subscriptionGracePeriods]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterDetails]", value: parameters.fields[.gameCenterDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperiments]", value: parameters.fields[.appStoreVersionExperiments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[androidToIosAppMappingDetails]", value: parameters.fields[.androidToIosAppMappingDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[androidToIosAppMappingDetails]", value: parameters.limit[.androidToIosAppMappingDetails].map { String($0) }),
            URLQueryItem(name: "limit[appClips]", value: parameters.limit[.appClips].map { String($0) }),
            URLQueryItem(name: "limit[appCustomProductPages]", value: parameters.limit[.appCustomProductPages].map { String($0) }),
            URLQueryItem(name: "limit[appEncryptionDeclarations]", value: parameters.limit[.appEncryptionDeclarations].map { String($0) }),
            URLQueryItem(name: "limit[appEvents]", value: parameters.limit[.appEvents].map { String($0) }),
            URLQueryItem(name: "limit[appInfos]", value: parameters.limit[.appInfos].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionExperimentsV2]", value: parameters.limit[.appStoreVersionExperimentsV2].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersions]", value: parameters.limit[.appStoreVersions].map { String($0) }),
            URLQueryItem(name: "limit[betaAppLocalizations]", value: parameters.limit[.betaAppLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[betaGroups]", value: parameters.limit[.betaGroups].map { String($0) }),
            URLQueryItem(name: "limit[builds]", value: parameters.limit[.builds].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterEnabledVersions]", value: parameters.limit[.gameCenterEnabledVersions].map { String($0) }),
            URLQueryItem(name: "limit[inAppPurchases]", value: parameters.limit[.inAppPurchases].map { String($0) }),
            URLQueryItem(name: "limit[inAppPurchasesV2]", value: parameters.limit[.inAppPurchasesV2].map { String($0) }),
            URLQueryItem(name: "limit[preReleaseVersions]", value: parameters.limit[.preReleaseVersions].map { String($0) }),
            URLQueryItem(name: "limit[promotedPurchases]", value: parameters.limit[.promotedPurchases].map { String($0) }),
            URLQueryItem(name: "limit[retentionMessages]", value: parameters.limit[.retentionMessages].map { String($0) }),
            URLQueryItem(name: "limit[reviewSubmissions]", value: parameters.limit[.reviewSubmissions].map { String($0) }),
            URLQueryItem(name: "limit[subscriptionGroups]", value: parameters.limit[.subscriptionGroups].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Apps
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppsResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var exists: Exists = Exists()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
            self.include = include
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Exists: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Exists, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct LimitValue: Hashable, Sendable {
            /// maximum resources per page
            public subscript() -> Int? {
                get { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] }
                set { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] = newValue }
            }

            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<LimitValue, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterAppStoreVersionsAppStoreState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var developerRemovedFromSale: Self { Self(rawValue: "DEVELOPER_REMOVED_FROM_SALE") }
            public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var invalidBinary: Self { Self(rawValue: "INVALID_BINARY") }
            public static var metadataRejected: Self { Self(rawValue: "METADATA_REJECTED") }
            public static var pendingAppleRelease: Self { Self(rawValue: "PENDING_APPLE_RELEASE") }
            public static var pendingContract: Self { Self(rawValue: "PENDING_CONTRACT") }
            public static var pendingDeveloperRelease: Self { Self(rawValue: "PENDING_DEVELOPER_RELEASE") }
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var preorderReadyForSale: Self { Self(rawValue: "PREORDER_READY_FOR_SALE") }
            public static var processingForAppStore: Self { Self(rawValue: "PROCESSING_FOR_APP_STORE") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var readyForSale: Self { Self(rawValue: "READY_FOR_SALE") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var removedFromSale: Self { Self(rawValue: "REMOVED_FROM_SALE") }
            public static var waitingForExportCompliance: Self { Self(rawValue: "WAITING_FOR_EXPORT_COMPLIANCE") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
            public static var notApplicable: Self { Self(rawValue: "NOT_APPLICABLE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterAppStoreVersionsPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOS: Self { Self(rawValue: "IOS") }
            public static var macOS: Self { Self(rawValue: "MAC_OS") }
            public static var tvOS: Self { Self(rawValue: "TV_OS") }
            public static var visionOS: Self { Self(rawValue: "VISION_OS") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterAppStoreVersionsAppVersionState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var invalidBinary: Self { Self(rawValue: "INVALID_BINARY") }
            public static var metadataRejected: Self { Self(rawValue: "METADATA_REJECTED") }
            public static var pendingAppleRelease: Self { Self(rawValue: "PENDING_APPLE_RELEASE") }
            public static var pendingDeveloperRelease: Self { Self(rawValue: "PENDING_DEVELOPER_RELEASE") }
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var processingForDistribution: Self { Self(rawValue: "PROCESSING_FOR_DISTRIBUTION") }
            public static var readyForDistribution: Self { Self(rawValue: "READY_FOR_DISTRIBUTION") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
            public static var waitingForExportCompliance: Self { Self(rawValue: "WAITING_FOR_EXPORT_COMPLIANCE") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterReviewSubmissionsState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var unresolvedIssues: Self { Self(rawValue: "UNRESOLVED_ISSUES") }
            public static var canceling: Self { Self(rawValue: "CANCELING") }
            public static var completing: Self { Self(rawValue: "COMPLETING") }
            public static var complete: Self { Self(rawValue: "COMPLETE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterReviewSubmissionsPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOS: Self { Self(rawValue: "IOS") }
            public static var macOS: Self { Self(rawValue: "MAC_OS") }
            public static var tvOS: Self { Self(rawValue: "TV_OS") }
            public static var visionOS: Self { Self(rawValue: "VISION_OS") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var bundleIdDesc: Self { Self(rawValue: "-bundleId") }
            public static var sku: Self { Self(rawValue: "sku") }
            public static var skuDesc: Self { Self(rawValue: "-sku") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsApps: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var accessibilityUrl: Self { Self(rawValue: "accessibilityUrl") }
            public static var name: Self { Self(rawValue: "name") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var sku: Self { Self(rawValue: "sku") }
            public static var primaryLocale: Self { Self(rawValue: "primaryLocale") }
            public static var isOrEverWasMadeForKids: Self { Self(rawValue: "isOrEverWasMadeForKids") }
            public static var subscriptionStatusUrl: Self { Self(rawValue: "subscriptionStatusUrl") }
            public static var subscriptionStatusUrlVersion: Self { Self(rawValue: "subscriptionStatusUrlVersion") }
            public static var subscriptionStatusUrlForSandbox: Self { Self(rawValue: "subscriptionStatusUrlForSandbox") }
            public static var subscriptionStatusUrlVersionForSandbox: Self { Self(rawValue: "subscriptionStatusUrlVersionForSandbox") }
            public static var contentRightsDeclaration: Self { Self(rawValue: "contentRightsDeclaration") }
            public static var streamlinedPurchasingEnabled: Self { Self(rawValue: "streamlinedPurchasingEnabled") }
            public static var groupPurchaseInvitationMode: Self { Self(rawValue: "groupPurchaseInvitationMode") }
            public static var accessibilityDeclarations: Self { Self(rawValue: "accessibilityDeclarations") }
            public static var appEncryptionDeclarations: Self { Self(rawValue: "appEncryptionDeclarations") }
            public static var appStoreIcon: Self { Self(rawValue: "appStoreIcon") }
            public static var ciProduct: Self { Self(rawValue: "ciProduct") }
            public static var betaTesters: Self { Self(rawValue: "betaTesters") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var appStoreVersions: Self { Self(rawValue: "appStoreVersions") }
            public static var appTags: Self { Self(rawValue: "appTags") }
            public static var preReleaseVersions: Self { Self(rawValue: "preReleaseVersions") }
            public static var betaAppLocalizations: Self { Self(rawValue: "betaAppLocalizations") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var betaLicenseAgreement: Self { Self(rawValue: "betaLicenseAgreement") }
            public static var betaAppReviewDetail: Self { Self(rawValue: "betaAppReviewDetail") }
            public static var appInfos: Self { Self(rawValue: "appInfos") }
            public static var appClips: Self { Self(rawValue: "appClips") }
            public static var appPricePoints: Self { Self(rawValue: "appPricePoints") }
            public static var endUserLicenseAgreement: Self { Self(rawValue: "endUserLicenseAgreement") }
            public static var appPriceSchedule: Self { Self(rawValue: "appPriceSchedule") }
            public static var appAvailabilityV2: Self { Self(rawValue: "appAvailabilityV2") }
            public static var inAppPurchases: Self { Self(rawValue: "inAppPurchases") }
            public static var subscriptionGroups: Self { Self(rawValue: "subscriptionGroups") }
            public static var retentionMessages: Self { Self(rawValue: "retentionMessages") }
            public static var gameCenterEnabledVersions: Self { Self(rawValue: "gameCenterEnabledVersions") }
            public static var performanceOverviews: Self { Self(rawValue: "performanceOverviews") }
            public static var perfPowerMetrics: Self { Self(rawValue: "perfPowerMetrics") }
            public static var appCustomProductPages: Self { Self(rawValue: "appCustomProductPages") }
            public static var inAppPurchasesV2: Self { Self(rawValue: "inAppPurchasesV2") }
            public static var promotedPurchases: Self { Self(rawValue: "promotedPurchases") }
            public static var appEvents: Self { Self(rawValue: "appEvents") }
            public static var reviewSubmissions: Self { Self(rawValue: "reviewSubmissions") }
            public static var subscriptionGracePeriod: Self { Self(rawValue: "subscriptionGracePeriod") }
            public static var customerReviews: Self { Self(rawValue: "customerReviews") }
            public static var customerReviewSummarizations: Self { Self(rawValue: "customerReviewSummarizations") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var appStoreVersionExperimentsV2: Self { Self(rawValue: "appStoreVersionExperimentsV2") }
            public static var alternativeDistributionKey: Self { Self(rawValue: "alternativeDistributionKey") }
            public static var analyticsReportRequests: Self { Self(rawValue: "analyticsReportRequests") }
            public static var marketplaceSearchDetail: Self { Self(rawValue: "marketplaceSearchDetail") }
            public static var buildUploads: Self { Self(rawValue: "buildUploads") }
            public static var backgroundAssets: Self { Self(rawValue: "backgroundAssets") }
            public static var assetLibrary: Self { Self(rawValue: "assetLibrary") }
            public static var betaFeedbackScreenshotSubmissions: Self { Self(rawValue: "betaFeedbackScreenshotSubmissions") }
            public static var betaFeedbackCrashSubmissions: Self { Self(rawValue: "betaFeedbackCrashSubmissions") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var webhooks: Self { Self(rawValue: "webhooks") }
            public static var androidToIosAppMappingDetails: Self { Self(rawValue: "androidToIosAppMappingDetails") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppEncryptionDeclarations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appDescription: Self { Self(rawValue: "appDescription") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var usesEncryption: Self { Self(rawValue: "usesEncryption") }
            public static var exempt: Self { Self(rawValue: "exempt") }
            public static var containsProprietaryCryptography: Self { Self(rawValue: "containsProprietaryCryptography") }
            public static var containsThirdPartyCryptography: Self { Self(rawValue: "containsThirdPartyCryptography") }
            public static var availableOnFrenchStore: Self { Self(rawValue: "availableOnFrenchStore") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var documentUrl: Self { Self(rawValue: "documentUrl") }
            public static var documentName: Self { Self(rawValue: "documentName") }
            public static var documentType: Self { Self(rawValue: "documentType") }
            public static var appEncryptionDeclarationState: Self { Self(rawValue: "appEncryptionDeclarationState") }
            public static var codeValue: Self { Self(rawValue: "codeValue") }
            public static var app: Self { Self(rawValue: "app") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var appEncryptionDeclarationDocument: Self { Self(rawValue: "appEncryptionDeclarationDocument") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBuildIcons: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iconAsset: Self { Self(rawValue: "iconAsset") }
            public static var iconType: Self { Self(rawValue: "iconType") }
            public static var masked: Self { Self(rawValue: "masked") }
            public static var name: Self { Self(rawValue: "name") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCiProducts: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var productType: Self { Self(rawValue: "productType") }
            public static var app: Self { Self(rawValue: "app") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var workflows: Self { Self(rawValue: "workflows") }
            public static var primaryRepositories: Self { Self(rawValue: "primaryRepositories") }
            public static var additionalRepositories: Self { Self(rawValue: "additionalRepositories") }
            public static var buildRuns: Self { Self(rawValue: "buildRuns") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var isInternalGroup: Self { Self(rawValue: "isInternalGroup") }
            public static var hasAccessToAllBuilds: Self { Self(rawValue: "hasAccessToAllBuilds") }
            public static var publicLinkEnabled: Self { Self(rawValue: "publicLinkEnabled") }
            public static var publicLinkId: Self { Self(rawValue: "publicLinkId") }
            public static var publicLinkLimitEnabled: Self { Self(rawValue: "publicLinkLimitEnabled") }
            public static var publicLinkLimit: Self { Self(rawValue: "publicLinkLimit") }
            public static var publicLink: Self { Self(rawValue: "publicLink") }
            public static var feedbackEnabled: Self { Self(rawValue: "feedbackEnabled") }
            public static var iosBuildsAvailableForAppleSiliconMac: Self { Self(rawValue: "iosBuildsAvailableForAppleSiliconMac") }
            public static var iosBuildsAvailableForAppleVision: Self { Self(rawValue: "iosBuildsAvailableForAppleVision") }
            public static var app: Self { Self(rawValue: "app") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var betaTesters: Self { Self(rawValue: "betaTesters") }
            public static var betaRecruitmentCriteria: Self { Self(rawValue: "betaRecruitmentCriteria") }
            public static var betaRecruitmentCriterionCompatibleBuildCheck: Self { Self(rawValue: "betaRecruitmentCriterionCompatibleBuildCheck") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var platform: Self { Self(rawValue: "platform") }
            public static var versionString: Self { Self(rawValue: "versionString") }
            public static var appStoreState: Self { Self(rawValue: "appStoreState") }
            public static var appVersionState: Self { Self(rawValue: "appVersionState") }
            public static var copyright: Self { Self(rawValue: "copyright") }
            public static var reviewType: Self { Self(rawValue: "reviewType") }
            public static var releaseType: Self { Self(rawValue: "releaseType") }
            public static var earliestReleaseDate: Self { Self(rawValue: "earliestReleaseDate") }
            public static var usesIdfa: Self { Self(rawValue: "usesIdfa") }
            public static var downloadable: Self { Self(rawValue: "downloadable") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var app: Self { Self(rawValue: "app") }
            public static var appStoreVersionLocalizations: Self { Self(rawValue: "appStoreVersionLocalizations") }
            public static var build: Self { Self(rawValue: "build") }
            public static var appStoreVersionPhasedRelease: Self { Self(rawValue: "appStoreVersionPhasedRelease") }
            public static var gameCenterAppVersion: Self { Self(rawValue: "gameCenterAppVersion") }
            public static var routingAppCoverage: Self { Self(rawValue: "routingAppCoverage") }
            public static var appStoreReviewDetail: Self { Self(rawValue: "appStoreReviewDetail") }
            public static var appStoreVersionSubmission: Self { Self(rawValue: "appStoreVersionSubmission") }
            public static var appClipDefaultExperience: Self { Self(rawValue: "appClipDefaultExperience") }
            public static var appStoreVersionExperiments: Self { Self(rawValue: "appStoreVersionExperiments") }
            public static var appStoreVersionExperimentsV2: Self { Self(rawValue: "appStoreVersionExperimentsV2") }
            public static var customerReviews: Self { Self(rawValue: "customerReviews") }
            public static var alternativeDistributionPackage: Self { Self(rawValue: "alternativeDistributionPackage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsPreReleaseVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaAppLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var feedbackEmail: Self { Self(rawValue: "feedbackEmail") }
            public static var marketingUrl: Self { Self(rawValue: "marketingUrl") }
            public static var privacyPolicyUrl: Self { Self(rawValue: "privacyPolicyUrl") }
            public static var tvOsPrivacyPolicy: Self { Self(rawValue: "tvOsPrivacyPolicy") }
            public static var description: Self { Self(rawValue: "description") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBuilds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var expired: Self { Self(rawValue: "expired") }
            public static var minOsVersion: Self { Self(rawValue: "minOsVersion") }
            public static var lsMinimumSystemVersion: Self { Self(rawValue: "lsMinimumSystemVersion") }
            public static var computedMinMacOsVersion: Self { Self(rawValue: "computedMinMacOsVersion") }
            public static var computedMinVisionOsVersion: Self { Self(rawValue: "computedMinVisionOsVersion") }
            public static var iconAssetToken: Self { Self(rawValue: "iconAssetToken") }
            public static var processingState: Self { Self(rawValue: "processingState") }
            public static var buildAudienceType: Self { Self(rawValue: "buildAudienceType") }
            public static var usesNonExemptEncryption: Self { Self(rawValue: "usesNonExemptEncryption") }
            public static var preReleaseVersion: Self { Self(rawValue: "preReleaseVersion") }
            public static var individualTesters: Self { Self(rawValue: "individualTesters") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var betaBuildLocalizations: Self { Self(rawValue: "betaBuildLocalizations") }
            public static var appEncryptionDeclaration: Self { Self(rawValue: "appEncryptionDeclaration") }
            public static var betaAppReviewSubmission: Self { Self(rawValue: "betaAppReviewSubmission") }
            public static var app: Self { Self(rawValue: "app") }
            public static var buildBetaDetail: Self { Self(rawValue: "buildBetaDetail") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var icons: Self { Self(rawValue: "icons") }
            public static var buildBundles: Self { Self(rawValue: "buildBundles") }
            public static var buildUpload: Self { Self(rawValue: "buildUpload") }
            public static var perfPowerMetrics: Self { Self(rawValue: "perfPowerMetrics") }
            public static var diagnosticSignatures: Self { Self(rawValue: "diagnosticSignatures") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaLicenseAgreements: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var agreementText: Self { Self(rawValue: "agreementText") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaAppReviewDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var contactFirstName: Self { Self(rawValue: "contactFirstName") }
            public static var contactLastName: Self { Self(rawValue: "contactLastName") }
            public static var contactPhone: Self { Self(rawValue: "contactPhone") }
            public static var contactEmail: Self { Self(rawValue: "contactEmail") }
            public static var demoAccountName: Self { Self(rawValue: "demoAccountName") }
            public static var demoAccountPassword: Self { Self(rawValue: "demoAccountPassword") }
            public static var demoAccountRequired: Self { Self(rawValue: "demoAccountRequired") }
            public static var notes: Self { Self(rawValue: "notes") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppInfos: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreState: Self { Self(rawValue: "appStoreState") }
            public static var state: Self { Self(rawValue: "state") }
            public static var appStoreAgeRating: Self { Self(rawValue: "appStoreAgeRating") }
            public static var australiaAgeRating: Self { Self(rawValue: "australiaAgeRating") }
            public static var brazilAgeRating: Self { Self(rawValue: "brazilAgeRating") }
            public static var brazilAgeRatingV2: Self { Self(rawValue: "brazilAgeRatingV2") }
            public static var franceAgeRating: Self { Self(rawValue: "franceAgeRating") }
            public static var koreaAgeRating: Self { Self(rawValue: "koreaAgeRating") }
            public static var app: Self { Self(rawValue: "app") }
            public static var ageRatingDeclaration: Self { Self(rawValue: "ageRatingDeclaration") }
            public static var appInfoLocalizations: Self { Self(rawValue: "appInfoLocalizations") }
            public static var primaryCategory: Self { Self(rawValue: "primaryCategory") }
            public static var primarySubcategoryOne: Self { Self(rawValue: "primarySubcategoryOne") }
            public static var primarySubcategoryTwo: Self { Self(rawValue: "primarySubcategoryTwo") }
            public static var secondaryCategory: Self { Self(rawValue: "secondaryCategory") }
            public static var secondarySubcategoryOne: Self { Self(rawValue: "secondarySubcategoryOne") }
            public static var secondarySubcategoryTwo: Self { Self(rawValue: "secondarySubcategoryTwo") }
            public static var territoryAgeRatings: Self { Self(rawValue: "territoryAgeRatings") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppClips: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var app: Self { Self(rawValue: "app") }
            public static var appClipDefaultExperiences: Self { Self(rawValue: "appClipDefaultExperiences") }
            public static var appClipAdvancedExperiences: Self { Self(rawValue: "appClipAdvancedExperiences") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsEndUserLicenseAgreements: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var agreementText: Self { Self(rawValue: "agreementText") }
            public static var app: Self { Self(rawValue: "app") }
            public static var territories: Self { Self(rawValue: "territories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var productId: Self { Self(rawValue: "productId") }
            public static var inAppPurchaseType: Self { Self(rawValue: "inAppPurchaseType") }
            public static var state: Self { Self(rawValue: "state") }
            public static var apps: Self { Self(rawValue: "apps") }
            public static var name: Self { Self(rawValue: "name") }
            public static var reviewNote: Self { Self(rawValue: "reviewNote") }
            public static var familySharable: Self { Self(rawValue: "familySharable") }
            public static var contentHosting: Self { Self(rawValue: "contentHosting") }
            public static var inAppPurchaseLocalizations: Self { Self(rawValue: "inAppPurchaseLocalizations") }
            public static var pricePoints: Self { Self(rawValue: "pricePoints") }
            public static var content: Self { Self(rawValue: "content") }
            public static var appStoreReviewScreenshot: Self { Self(rawValue: "appStoreReviewScreenshot") }
            public static var promotedPurchase: Self { Self(rawValue: "promotedPurchase") }
            public static var iapPriceSchedule: Self { Self(rawValue: "iapPriceSchedule") }
            public static var inAppPurchaseAvailability: Self { Self(rawValue: "inAppPurchaseAvailability") }
            public static var images: Self { Self(rawValue: "images") }
            public static var offerCodes: Self { Self(rawValue: "offerCodes") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var subscriptions: Self { Self(rawValue: "subscriptions") }
            public static var subscriptionGroupLocalizations: Self { Self(rawValue: "subscriptionGroupLocalizations") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRetentionMessages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var subscriptions: Self { Self(rawValue: "subscriptions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterEnabledVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var platform: Self { Self(rawValue: "platform") }
            public static var versionString: Self { Self(rawValue: "versionString") }
            public static var iconAsset: Self { Self(rawValue: "iconAsset") }
            public static var compatibleVersions: Self { Self(rawValue: "compatibleVersions") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCustomProductPages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var url: Self { Self(rawValue: "url") }
            public static var visible: Self { Self(rawValue: "visible") }
            public static var app: Self { Self(rawValue: "app") }
            public static var appCustomProductPageVersions: Self { Self(rawValue: "appCustomProductPageVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsPromotedPurchases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var visibleForAllUsers: Self { Self(rawValue: "visibleForAllUsers") }
            public static var enabled: Self { Self(rawValue: "enabled") }
            public static var state: Self { Self(rawValue: "state") }
            public static var inAppPurchaseV2: Self { Self(rawValue: "inAppPurchaseV2") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppEvents: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var badge: Self { Self(rawValue: "badge") }
            public static var eventState: Self { Self(rawValue: "eventState") }
            public static var deepLink: Self { Self(rawValue: "deepLink") }
            public static var purchaseRequirement: Self { Self(rawValue: "purchaseRequirement") }
            public static var primaryLocale: Self { Self(rawValue: "primaryLocale") }
            public static var priority: Self { Self(rawValue: "priority") }
            public static var purpose: Self { Self(rawValue: "purpose") }
            public static var territorySchedules: Self { Self(rawValue: "territorySchedules") }
            public static var archivedTerritorySchedules: Self { Self(rawValue: "archivedTerritorySchedules") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsReviewSubmissions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var platform: Self { Self(rawValue: "platform") }
            public static var submittedDate: Self { Self(rawValue: "submittedDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var app: Self { Self(rawValue: "app") }
            public static var items: Self { Self(rawValue: "items") }
            public static var appStoreVersionForReview: Self { Self(rawValue: "appStoreVersionForReview") }
            public static var submittedByActor: Self { Self(rawValue: "submittedByActor") }
            public static var lastUpdatedByActor: Self { Self(rawValue: "lastUpdatedByActor") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionGracePeriods: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var optIn: Self { Self(rawValue: "optIn") }
            public static var sandboxOptIn: Self { Self(rawValue: "sandboxOptIn") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var renewalType: Self { Self(rawValue: "renewalType") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var arcadeEnabled: Self { Self(rawValue: "arcadeEnabled") }
            public static var challengeEnabled: Self { Self(rawValue: "challengeEnabled") }
            public static var app: Self { Self(rawValue: "app") }
            public static var gameCenterAppVersions: Self { Self(rawValue: "gameCenterAppVersions") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var gameCenterLeaderboardsV2: Self { Self(rawValue: "gameCenterLeaderboardsV2") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterLeaderboardSetsV2: Self { Self(rawValue: "gameCenterLeaderboardSetsV2") }
            public static var gameCenterAchievements: Self { Self(rawValue: "gameCenterAchievements") }
            public static var gameCenterAchievementsV2: Self { Self(rawValue: "gameCenterAchievementsV2") }
            public static var gameCenterActivities: Self { Self(rawValue: "gameCenterActivities") }
            public static var gameCenterChallenges: Self { Self(rawValue: "gameCenterChallenges") }
            public static var defaultLeaderboard: Self { Self(rawValue: "defaultLeaderboard") }
            public static var defaultLeaderboardV2: Self { Self(rawValue: "defaultLeaderboardV2") }
            public static var defaultGroupLeaderboard: Self { Self(rawValue: "defaultGroupLeaderboard") }
            public static var defaultGroupLeaderboardV2: Self { Self(rawValue: "defaultGroupLeaderboardV2") }
            public static var achievementReleases: Self { Self(rawValue: "achievementReleases") }
            public static var activityReleases: Self { Self(rawValue: "activityReleases") }
            public static var challengeReleases: Self { Self(rawValue: "challengeReleases") }
            public static var leaderboardReleases: Self { Self(rawValue: "leaderboardReleases") }
            public static var leaderboardSetReleases: Self { Self(rawValue: "leaderboardSetReleases") }
            public static var blockedPlayers: Self { Self(rawValue: "blockedPlayers") }
            public static var challengesMinimumPlatformVersions: Self { Self(rawValue: "challengesMinimumPlatformVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperiments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var trafficProportion: Self { Self(rawValue: "trafficProportion") }
            public static var state: Self { Self(rawValue: "state") }
            public static var reviewRequired: Self { Self(rawValue: "reviewRequired") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var app: Self { Self(rawValue: "app") }
            public static var latestControlVersion: Self { Self(rawValue: "latestControlVersion") }
            public static var controlVersions: Self { Self(rawValue: "controlVersions") }
            public static var appStoreVersionExperimentTreatments: Self { Self(rawValue: "appStoreVersionExperimentTreatments") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAndroidToIosAppMappingDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var packageName: Self { Self(rawValue: "packageName") }
            public static var appSigningKeyPublicCertificateSha256Fingerprints: Self { Self(rawValue: "appSigningKeyPublicCertificateSha256Fingerprints") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appEncryptionDeclarations: Self { Self(rawValue: "appEncryptionDeclarations") }
            public static var appStoreIcon: Self { Self(rawValue: "appStoreIcon") }
            public static var ciProduct: Self { Self(rawValue: "ciProduct") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var appStoreVersions: Self { Self(rawValue: "appStoreVersions") }
            public static var preReleaseVersions: Self { Self(rawValue: "preReleaseVersions") }
            public static var betaAppLocalizations: Self { Self(rawValue: "betaAppLocalizations") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var betaLicenseAgreement: Self { Self(rawValue: "betaLicenseAgreement") }
            public static var betaAppReviewDetail: Self { Self(rawValue: "betaAppReviewDetail") }
            public static var appInfos: Self { Self(rawValue: "appInfos") }
            public static var appClips: Self { Self(rawValue: "appClips") }
            public static var endUserLicenseAgreement: Self { Self(rawValue: "endUserLicenseAgreement") }
            public static var inAppPurchases: Self { Self(rawValue: "inAppPurchases") }
            public static var subscriptionGroups: Self { Self(rawValue: "subscriptionGroups") }
            public static var retentionMessages: Self { Self(rawValue: "retentionMessages") }
            public static var gameCenterEnabledVersions: Self { Self(rawValue: "gameCenterEnabledVersions") }
            public static var appCustomProductPages: Self { Self(rawValue: "appCustomProductPages") }
            public static var inAppPurchasesV2: Self { Self(rawValue: "inAppPurchasesV2") }
            public static var promotedPurchases: Self { Self(rawValue: "promotedPurchases") }
            public static var appEvents: Self { Self(rawValue: "appEvents") }
            public static var reviewSubmissions: Self { Self(rawValue: "reviewSubmissions") }
            public static var subscriptionGracePeriod: Self { Self(rawValue: "subscriptionGracePeriod") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var appStoreVersionExperimentsV2: Self { Self(rawValue: "appStoreVersionExperimentsV2") }
            public static var androidToIosAppMappingDetails: Self { Self(rawValue: "androidToIosAppMappingDetails") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<AppsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'bundleId'
    public static var bundleId: RelationKey<AppsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[bundleId]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'sku'
    public static var sku: RelationKey<AppsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[sku]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'appStoreVersions.appStoreState'
    public static var appStoreVersionsAppStoreState: RelationKey<AppsGetCollection.Parameters.Filter, [AppsGetCollection.Parameters.FilterAppStoreVersionsAppStoreState]?> {
        .init(Relation(key: "filter[appStoreVersions.appStoreState]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'appStoreVersions.platform'
    public static var appStoreVersionsPlatform: RelationKey<AppsGetCollection.Parameters.Filter, [AppsGetCollection.Parameters.FilterAppStoreVersionsPlatform]?> {
        .init(Relation(key: "filter[appStoreVersions.platform]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'appStoreVersions.appVersionState'
    public static var appStoreVersionsAppVersionState: RelationKey<AppsGetCollection.Parameters.Filter, [AppsGetCollection.Parameters.FilterAppStoreVersionsAppVersionState]?> {
        .init(Relation(key: "filter[appStoreVersions.appVersionState]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'reviewSubmissions.state'
    public static var reviewSubmissionsState: RelationKey<AppsGetCollection.Parameters.Filter, [AppsGetCollection.Parameters.FilterReviewSubmissionsState]?> {
        .init(Relation(key: "filter[reviewSubmissions.state]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by attribute 'reviewSubmissions.platform'
    public static var reviewSubmissionsPlatform: RelationKey<AppsGetCollection.Parameters.Filter, [AppsGetCollection.Parameters.FilterReviewSubmissionsPlatform]?> {
        .init(Relation(key: "filter[reviewSubmissions.platform]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'appStoreVersions'
    public static var appStoreVersions: RelationKey<AppsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<AppsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Exists {
    /// filter by existence or non-existence of related 'gameCenterEnabledVersions'
    public static var gameCenterEnabledVersions: RelationKey<AppsGetCollection.Parameters.Exists, Bool?> {
        .init(Relation(key: "exists[gameCenterEnabledVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appEncryptionDeclarations
    public static var appEncryptionDeclarations: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppEncryptionDeclarations]?> {
        .init(Relation(key: "fields[appEncryptionDeclarations]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type buildIcons
    public static var buildIcons: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsBuildIcons]?> {
        .init(Relation(key: "fields[buildIcons]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type ciProducts
    public static var ciProducts: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsCiProducts]?> {
        .init(Relation(key: "fields[ciProducts]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaGroups
    public static var betaGroups: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsBetaGroups]?> {
        .init(Relation(key: "fields[betaGroups]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type preReleaseVersions
    public static var preReleaseVersions: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsPreReleaseVersions]?> {
        .init(Relation(key: "fields[preReleaseVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppLocalizations
    public static var betaAppLocalizations: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsBetaAppLocalizations]?> {
        .init(Relation(key: "fields[betaAppLocalizations]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaLicenseAgreements
    public static var betaLicenseAgreements: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsBetaLicenseAgreements]?> {
        .init(Relation(key: "fields[betaLicenseAgreements]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppReviewDetails
    public static var betaAppReviewDetails: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsBetaAppReviewDetails]?> {
        .init(Relation(key: "fields[betaAppReviewDetails]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appInfos
    public static var appInfos: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppInfos]?> {
        .init(Relation(key: "fields[appInfos]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appClips
    public static var appClips: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppClips]?> {
        .init(Relation(key: "fields[appClips]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type endUserLicenseAgreements
    public static var endUserLicenseAgreements: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsEndUserLicenseAgreements]?> {
        .init(Relation(key: "fields[endUserLicenseAgreements]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchases
    public static var inAppPurchases: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsInAppPurchases]?> {
        .init(Relation(key: "fields[inAppPurchases]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroups
    public static var subscriptionGroups: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsSubscriptionGroups]?> {
        .init(Relation(key: "fields[subscriptionGroups]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessages
    public static var retentionMessages: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsRetentionMessages]?> {
        .init(Relation(key: "fields[retentionMessages]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterEnabledVersions
    public static var gameCenterEnabledVersions: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsGameCenterEnabledVersions]?> {
        .init(Relation(key: "fields[gameCenterEnabledVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPages
    public static var appCustomProductPages: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppCustomProductPages]?> {
        .init(Relation(key: "fields[appCustomProductPages]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type promotedPurchases
    public static var promotedPurchases: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsPromotedPurchases]?> {
        .init(Relation(key: "fields[promotedPurchases]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appEvents
    public static var appEvents: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppEvents]?> {
        .init(Relation(key: "fields[appEvents]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type reviewSubmissions
    public static var reviewSubmissions: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsReviewSubmissions]?> {
        .init(Relation(key: "fields[reviewSubmissions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGracePeriods
    public static var subscriptionGracePeriods: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsSubscriptionGracePeriods]?> {
        .init(Relation(key: "fields[subscriptionGracePeriods]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterDetails
    public static var gameCenterDetails: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsGameCenterDetails]?> {
        .init(Relation(key: "fields[gameCenterDetails]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperiments
    public static var appStoreVersionExperiments: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAppStoreVersionExperiments]?> {
        .init(Relation(key: "fields[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type androidToIosAppMappingDetails
    public static var androidToIosAppMappingDetails: RelationKey<AppsGetCollection.Parameters.Fields, [AppsGetCollection.Parameters.FieldsAndroidToIosAppMappingDetails]?> {
        .init(Relation(key: "fields[androidToIosAppMappingDetails]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related androidToIosAppMappingDetails returned (when they are included)
    public static var androidToIosAppMappingDetails: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[androidToIosAppMappingDetails]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appClips returned (when they are included)
    public static var appClips: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appClips]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appCustomProductPages returned (when they are included)
    public static var appCustomProductPages: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appCustomProductPages]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appEncryptionDeclarations returned (when they are included)
    public static var appEncryptionDeclarations: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appEncryptionDeclarations]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appEvents returned (when they are included)
    public static var appEvents: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appEvents]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appInfos returned (when they are included)
    public static var appInfos: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appInfos]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appStoreVersionExperimentsV2 returned (when they are included)
    public static var appStoreVersionExperimentsV2: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionExperimentsV2]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related appStoreVersions returned (when they are included)
    public static var appStoreVersions: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related betaAppLocalizations returned (when they are included)
    public static var betaAppLocalizations: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[betaAppLocalizations]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related betaGroups returned (when they are included)
    public static var betaGroups: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[betaGroups]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related builds returned (when they are included)
    public static var builds: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[builds]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterEnabledVersions returned (when they are included)
    public static var gameCenterEnabledVersions: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterEnabledVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related inAppPurchases returned (when they are included)
    public static var inAppPurchases: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[inAppPurchases]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related inAppPurchasesV2 returned (when they are included)
    public static var inAppPurchasesV2: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[inAppPurchasesV2]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related preReleaseVersions returned (when they are included)
    public static var preReleaseVersions: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[preReleaseVersions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related promotedPurchases returned (when they are included)
    public static var promotedPurchases: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[promotedPurchases]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related retentionMessages returned (when they are included)
    public static var retentionMessages: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[retentionMessages]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related reviewSubmissions returned (when they are included)
    public static var reviewSubmissions: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[reviewSubmissions]"))
    }
}

extension RelationKey where Group == AppsGetCollection.Parameters.LimitValue {
    /// maximum number of related subscriptionGroups returned (when they are included)
    public static var subscriptionGroups: RelationKey<AppsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[subscriptionGroups]"))
    }
}
