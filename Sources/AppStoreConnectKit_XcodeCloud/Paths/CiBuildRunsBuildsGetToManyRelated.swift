import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiBuildRunsBuildsGetToManyRelated: Endpoint {
    public typealias Response = BuildsResponse

    public var path: String {
        return "/v1/ciBuildRuns/\(id)/builds"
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
            URLQueryItem(name: "filter[version]", value: parameters.filter[.version]?.joined(separator: ",")),
            URLQueryItem(name: "filter[expired]", value: parameters.filter[.expired]?.joined(separator: ",")),
            URLQueryItem(name: "filter[processingState]", value: parameters.filter[.processingState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[betaAppReviewSubmission.betaReviewState]", value: parameters.filter[.betaAppReviewSubmissionBetaReviewState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[usesNonExemptEncryption]", value: parameters.filter[.usesNonExemptEncryption]?.joined(separator: ",")),
            URLQueryItem(name: "filter[preReleaseVersion.version]", value: parameters.filter[.preReleaseVersionVersion]?.joined(separator: ",")),
            URLQueryItem(name: "filter[preReleaseVersion.platform]", value: parameters.filter[.preReleaseVersionPlatform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[buildAudienceType]", value: parameters.filter[.buildAudienceType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[preReleaseVersion]", value: parameters.filter[.preReleaseVersion]?.joined(separator: ",")),
            URLQueryItem(name: "filter[app]", value: parameters.filter[.app]?.joined(separator: ",")),
            URLQueryItem(name: "filter[betaGroups]", value: parameters.filter[.betaGroups]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersion]", value: parameters.filter[.appStoreVersion]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "exists[usesNonExemptEncryption]", value: parameters.exists[.usesNonExemptEncryption].map { String(describing: $0) }),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[preReleaseVersions]", value: parameters.fields[.preReleaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaTesters]", value: parameters.fields[.betaTesters]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaGroups]", value: parameters.fields[.betaGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaBuildLocalizations]", value: parameters.fields[.betaBuildLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEncryptionDeclarations]", value: parameters.fields[.appEncryptionDeclarations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaAppReviewSubmissions]", value: parameters.fields[.betaAppReviewSubmissions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[buildBetaDetails]", value: parameters.fields[.buildBetaDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[buildIcons]", value: parameters.fields[.buildIcons]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[buildBundles]", value: parameters.fields[.buildBundles]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[buildUploads]", value: parameters.fields[.buildUploads]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[individualTesters]", value: parameters.limit[.individualTesters].map { String($0) }),
            URLQueryItem(name: "limit[betaGroups]", value: parameters.limit[.betaGroups].map { String($0) }),
            URLQueryItem(name: "limit[betaBuildLocalizations]", value: parameters.limit[.betaBuildLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[icons]", value: parameters.limit[.icons].map { String($0) }),
            URLQueryItem(name: "limit[buildBundles]", value: parameters.limit[.buildBundles].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Builds
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BuildsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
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

        public struct FilterProcessingState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var processing: Self { Self(rawValue: "PROCESSING") }
            public static var failed: Self { Self(rawValue: "FAILED") }
            public static var invalid: Self { Self(rawValue: "INVALID") }
            public static var valid: Self { Self(rawValue: "VALID") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterBetaAppReviewSubmissionBetaReviewState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterPreReleaseVersionPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct FilterBuildAudienceType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var internalOnly: Self { Self(rawValue: "INTERNAL_ONLY") }
            public static var appStoreEligible: Self { Self(rawValue: "APP_STORE_ELIGIBLE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var versionDesc: Self { Self(rawValue: "-version") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var uploadedDateDesc: Self { Self(rawValue: "-uploadedDate") }
            public static var preReleaseVersion: Self { Self(rawValue: "preReleaseVersion") }
            public static var preReleaseVersionDesc: Self { Self(rawValue: "-preReleaseVersion") }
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

        public struct FieldsBetaTesters: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var firstName: Self { Self(rawValue: "firstName") }
            public static var lastName: Self { Self(rawValue: "lastName") }
            public static var email: Self { Self(rawValue: "email") }
            public static var inviteType: Self { Self(rawValue: "inviteType") }
            public static var state: Self { Self(rawValue: "state") }
            public static var appDevices: Self { Self(rawValue: "appDevices") }
            public static var apps: Self { Self(rawValue: "apps") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var builds: Self { Self(rawValue: "builds") }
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

        public struct FieldsBetaBuildLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var whatsNew: Self { Self(rawValue: "whatsNew") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var build: Self { Self(rawValue: "build") }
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

        public struct FieldsBetaAppReviewSubmissions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var betaReviewState: Self { Self(rawValue: "betaReviewState") }
            public static var submittedDate: Self { Self(rawValue: "submittedDate") }
            public static var build: Self { Self(rawValue: "build") }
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

        public struct FieldsBuildBetaDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var autoNotifyEnabled: Self { Self(rawValue: "autoNotifyEnabled") }
            public static var internalBuildState: Self { Self(rawValue: "internalBuildState") }
            public static var externalBuildState: Self { Self(rawValue: "externalBuildState") }
            public static var build: Self { Self(rawValue: "build") }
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

        public struct FieldsBuildBundles: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var bundleType: Self { Self(rawValue: "bundleType") }
            public static var sdkBuild: Self { Self(rawValue: "sdkBuild") }
            public static var platformBuild: Self { Self(rawValue: "platformBuild") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var hasSirikit: Self { Self(rawValue: "hasSirikit") }
            public static var hasOnDemandResources: Self { Self(rawValue: "hasOnDemandResources") }
            public static var hasPrerenderedIcon: Self { Self(rawValue: "hasPrerenderedIcon") }
            public static var usesLocationServices: Self { Self(rawValue: "usesLocationServices") }
            public static var isIosBuildMacAppStoreCompatible: Self { Self(rawValue: "isIosBuildMacAppStoreCompatible") }
            public static var includesSymbols: Self { Self(rawValue: "includesSymbols") }
            public static var dSYMUrl: Self { Self(rawValue: "dSYMUrl") }
            public static var supportedArchitectures: Self { Self(rawValue: "supportedArchitectures") }
            public static var requiredCapabilities: Self { Self(rawValue: "requiredCapabilities") }
            public static var deviceProtocols: Self { Self(rawValue: "deviceProtocols") }
            public static var locales: Self { Self(rawValue: "locales") }
            public static var entitlements: Self { Self(rawValue: "entitlements") }
            public static var baDownloadAllowance: Self { Self(rawValue: "baDownloadAllowance") }
            public static var baMaxInstallSize: Self { Self(rawValue: "baMaxInstallSize") }
            public static var minimumOsVersion: Self { Self(rawValue: "minimumOsVersion") }
            public static var appClipDomainCacheStatus: Self { Self(rawValue: "appClipDomainCacheStatus") }
            public static var appClipDomainDebugStatus: Self { Self(rawValue: "appClipDomainDebugStatus") }
            public static var betaAppClipInvocations: Self { Self(rawValue: "betaAppClipInvocations") }
            public static var buildBundleFileSizes: Self { Self(rawValue: "buildBundleFileSizes") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBuildUploads: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var cfBundleShortVersionString: Self { Self(rawValue: "cfBundleShortVersionString") }
            public static var cfBundleVersion: Self { Self(rawValue: "cfBundleVersion") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var build: Self { Self(rawValue: "build") }
            public static var assetFile: Self { Self(rawValue: "assetFile") }
            public static var assetDescriptionFile: Self { Self(rawValue: "assetDescriptionFile") }
            public static var assetSpiFile: Self { Self(rawValue: "assetSpiFile") }
            public static var buildUploadFiles: Self { Self(rawValue: "buildUploadFiles") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'version'
    public static var version: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[version]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'expired'
    public static var expired: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[expired]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'processingState'
    public static var processingState: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [CiBuildRunsBuildsGetToManyRelated.Parameters.FilterProcessingState]?> {
        .init(Relation(key: "filter[processingState]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'betaAppReviewSubmission.betaReviewState'
    public static var betaAppReviewSubmissionBetaReviewState: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [CiBuildRunsBuildsGetToManyRelated.Parameters.FilterBetaAppReviewSubmissionBetaReviewState]?> {
        .init(Relation(key: "filter[betaAppReviewSubmission.betaReviewState]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'usesNonExemptEncryption'
    public static var usesNonExemptEncryption: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[usesNonExemptEncryption]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'preReleaseVersion.version'
    public static var preReleaseVersionVersion: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[preReleaseVersion.version]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'preReleaseVersion.platform'
    public static var preReleaseVersionPlatform: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [CiBuildRunsBuildsGetToManyRelated.Parameters.FilterPreReleaseVersionPlatform]?> {
        .init(Relation(key: "filter[preReleaseVersion.platform]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'buildAudienceType'
    public static var buildAudienceType: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [CiBuildRunsBuildsGetToManyRelated.Parameters.FilterBuildAudienceType]?> {
        .init(Relation(key: "filter[buildAudienceType]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'preReleaseVersion'
    public static var preReleaseVersion: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[preReleaseVersion]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'app'
    public static var app: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[app]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'betaGroups'
    public static var betaGroups: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[betaGroups]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'appStoreVersion'
    public static var appStoreVersion: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appStoreVersion]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Exists {
    /// filter by attribute 'usesNonExemptEncryption'
    public static var usesNonExemptEncryption: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Exists, Bool?> {
        .init(Relation(key: "exists[usesNonExemptEncryption]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type preReleaseVersions
    public static var preReleaseVersions: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsPreReleaseVersions]?> {
        .init(Relation(key: "fields[preReleaseVersions]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaTesters
    public static var betaTesters: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBetaTesters]?> {
        .init(Relation(key: "fields[betaTesters]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaGroups
    public static var betaGroups: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBetaGroups]?> {
        .init(Relation(key: "fields[betaGroups]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaBuildLocalizations
    public static var betaBuildLocalizations: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBetaBuildLocalizations]?> {
        .init(Relation(key: "fields[betaBuildLocalizations]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEncryptionDeclarations
    public static var appEncryptionDeclarations: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsAppEncryptionDeclarations]?> {
        .init(Relation(key: "fields[appEncryptionDeclarations]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppReviewSubmissions
    public static var betaAppReviewSubmissions: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBetaAppReviewSubmissions]?> {
        .init(Relation(key: "fields[betaAppReviewSubmissions]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type buildBetaDetails
    public static var buildBetaDetails: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBuildBetaDetails]?> {
        .init(Relation(key: "fields[buildBetaDetails]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type buildIcons
    public static var buildIcons: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBuildIcons]?> {
        .init(Relation(key: "fields[buildIcons]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type buildBundles
    public static var buildBundles: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBuildBundles]?> {
        .init(Relation(key: "fields[buildBundles]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type buildUploads
    public static var buildUploads: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.Fields, [CiBuildRunsBuildsGetToManyRelated.Parameters.FieldsBuildUploads]?> {
        .init(Relation(key: "fields[buildUploads]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related individualTesters returned (when they are included)
    public static var individualTesters: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[individualTesters]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related betaGroups returned (when they are included)
    public static var betaGroups: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[betaGroups]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related betaBuildLocalizations returned (when they are included)
    public static var betaBuildLocalizations: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[betaBuildLocalizations]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related icons returned (when they are included)
    public static var icons: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[icons]"))
    }
}

extension RelationKey where Group == CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related buildBundles returned (when they are included)
    public static var buildBundles: RelationKey<CiBuildRunsBuildsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[buildBundles]"))
    }
}
