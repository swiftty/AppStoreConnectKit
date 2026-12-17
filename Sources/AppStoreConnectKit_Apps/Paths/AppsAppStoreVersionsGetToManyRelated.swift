import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAppStoreVersionsGetToManyRelated: Endpoint {
    public typealias Response = AppStoreVersionsResponse

    public var path: String {
        return "/v1/apps/\(id)/appStoreVersions"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters = Parameters()

    public init(
        id: String,
        parameters: Parameters = Parameters()
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[platform]", value: parameters.filter[.platform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[versionString]", value: parameters.filter[.versionString]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreState]", value: parameters.filter[.appStoreState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[appVersionState]", value: parameters.filter[.appVersionState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionLocalizations]", value: parameters.fields[.appStoreVersionLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionPhasedReleases]", value: parameters.fields[.appStoreVersionPhasedReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAppVersions]", value: parameters.fields[.gameCenterAppVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[routingAppCoverages]", value: parameters.fields[.routingAppCoverages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreReviewDetails]", value: parameters.fields[.appStoreReviewDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionSubmissions]", value: parameters.fields[.appStoreVersionSubmissions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipDefaultExperiences]", value: parameters.fields[.appClipDefaultExperiences]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperiments]", value: parameters.fields[.appStoreVersionExperiments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[alternativeDistributionPackages]", value: parameters.fields[.alternativeDistributionPackages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionLocalizations]", value: parameters.limit[.appStoreVersionLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionExperiments]", value: parameters.limit[.appStoreVersionExperiments].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionExperimentsV2]", value: parameters.limit[.appStoreVersionExperimentsV2].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppStoreVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppStoreVersionsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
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

        public struct FilterPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct FilterAppStoreState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct FilterAppVersionState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct FieldsAppStoreVersionLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var description: Self { Self(rawValue: "description") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var keywords: Self { Self(rawValue: "keywords") }
            public static var marketingUrl: Self { Self(rawValue: "marketingUrl") }
            public static var promotionalText: Self { Self(rawValue: "promotionalText") }
            public static var supportUrl: Self { Self(rawValue: "supportUrl") }
            public static var whatsNew: Self { Self(rawValue: "whatsNew") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var placements: Self { Self(rawValue: "placements") }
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

        public struct FieldsAppStoreVersionPhasedReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var phasedReleaseState: Self { Self(rawValue: "phasedReleaseState") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var totalPauseDuration: Self { Self(rawValue: "totalPauseDuration") }
            public static var currentDayNumber: Self { Self(rawValue: "currentDayNumber") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterAppVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var enabled: Self { Self(rawValue: "enabled") }
            public static var compatibilityVersions: Self { Self(rawValue: "compatibilityVersions") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRoutingAppCoverages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreReviewDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var contactFirstName: Self { Self(rawValue: "contactFirstName") }
            public static var contactLastName: Self { Self(rawValue: "contactLastName") }
            public static var contactPhone: Self { Self(rawValue: "contactPhone") }
            public static var contactEmail: Self { Self(rawValue: "contactEmail") }
            public static var demoAccountName: Self { Self(rawValue: "demoAccountName") }
            public static var demoAccountPassword: Self { Self(rawValue: "demoAccountPassword") }
            public static var demoAccountRequired: Self { Self(rawValue: "demoAccountRequired") }
            public static var notes: Self { Self(rawValue: "notes") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreReviewAttachments: Self { Self(rawValue: "appStoreReviewAttachments") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsAppStoreVersionSubmissions: String, Hashable, Codable, Sendable {
            case appStoreVersion
        }

        public struct FieldsAppClipDefaultExperiences: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var action: Self { Self(rawValue: "action") }
            public static var appClip: Self { Self(rawValue: "appClip") }
            public static var releaseWithAppStoreVersion: Self { Self(rawValue: "releaseWithAppStoreVersion") }
            public static var appClipDefaultExperienceLocalizations: Self { Self(rawValue: "appClipDefaultExperienceLocalizations") }
            public static var appClipAppStoreReviewDetail: Self { Self(rawValue: "appClipAppStoreReviewDetail") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperiments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var trafficProportion: Self { Self(rawValue: "trafficProportion") }
            public static var state: Self { Self(rawValue: "state") }
            public static var reviewRequired: Self { Self(rawValue: "reviewRequired") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreVersionExperimentTreatments: Self { Self(rawValue: "appStoreVersionExperimentTreatments") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var app: Self { Self(rawValue: "app") }
            public static var latestControlVersion: Self { Self(rawValue: "latestControlVersion") }
            public static var controlVersions: Self { Self(rawValue: "controlVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAlternativeDistributionPackages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
            public static var alternativeDistributionPackage: Self { Self(rawValue: "alternativeDistributionPackage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'platform'
    public static var platform: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Filter, [AppsAppStoreVersionsGetToManyRelated.Parameters.FilterPlatform]?> {
        .init(Relation(key: "filter[platform]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'versionString'
    public static var versionString: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[versionString]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'appStoreState'
    public static var appStoreState: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Filter, [AppsAppStoreVersionsGetToManyRelated.Parameters.FilterAppStoreState]?> {
        .init(Relation(key: "filter[appStoreState]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'appVersionState'
    public static var appVersionState: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Filter, [AppsAppStoreVersionsGetToManyRelated.Parameters.FilterAppVersionState]?> {
        .init(Relation(key: "filter[appVersionState]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionLocalizations
    public static var appStoreVersionLocalizations: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppStoreVersionLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionLocalizations]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionPhasedReleases
    public static var appStoreVersionPhasedReleases: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppStoreVersionPhasedReleases]?> {
        .init(Relation(key: "fields[appStoreVersionPhasedReleases]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAppVersions
    public static var gameCenterAppVersions: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsGameCenterAppVersions]?> {
        .init(Relation(key: "fields[gameCenterAppVersions]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type routingAppCoverages
    public static var routingAppCoverages: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsRoutingAppCoverages]?> {
        .init(Relation(key: "fields[routingAppCoverages]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreReviewDetails
    public static var appStoreReviewDetails: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppStoreReviewDetails]?> {
        .init(Relation(key: "fields[appStoreReviewDetails]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionSubmissions
    public static var appStoreVersionSubmissions: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppStoreVersionSubmissions]?> {
        .init(Relation(key: "fields[appStoreVersionSubmissions]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipDefaultExperiences
    public static var appClipDefaultExperiences: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppClipDefaultExperiences]?> {
        .init(Relation(key: "fields[appClipDefaultExperiences]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperiments
    public static var appStoreVersionExperiments: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAppStoreVersionExperiments]?> {
        .init(Relation(key: "fields[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackages
    public static var alternativeDistributionPackages: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.Fields, [AppsAppStoreVersionsGetToManyRelated.Parameters.FieldsAlternativeDistributionPackages]?> {
        .init(Relation(key: "fields[alternativeDistributionPackages]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appStoreVersionLocalizations returned (when they are included)
    public static var appStoreVersionLocalizations: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionLocalizations]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appStoreVersionExperiments returned (when they are included)
    public static var appStoreVersionExperiments: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == AppsAppStoreVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appStoreVersionExperimentsV2 returned (when they are included)
    public static var appStoreVersionExperimentsV2: RelationKey<AppsAppStoreVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionExperimentsV2]"))
    }
}
