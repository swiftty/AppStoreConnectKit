import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated: Endpoint {
    public typealias Response = AppStoreVersionExperimentsV2Response

    public var path: String {
        return "/v1/appStoreVersions/\(id)/appStoreVersionExperimentsV2"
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
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperiments]", value: parameters.fields[.appStoreVersionExperiments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatments]", value: parameters.fields[.appStoreVersionExperimentTreatments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[controlVersions]", value: parameters.limit[.controlVersions].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionExperimentTreatments]", value: parameters.limit[.appStoreVersionExperimentTreatments].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppStoreVersionExperiments
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppStoreVersionExperimentsV2Response.self, from: data)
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

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var completed: Self { Self(rawValue: "COMPLETED") }
            public static var stopped: Self { Self(rawValue: "STOPPED") }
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

        public struct FieldsAppStoreVersionExperimentTreatments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var appIcon: Self { Self(rawValue: "appIcon") }
            public static var appIconName: Self { Self(rawValue: "appIconName") }
            public static var promotedDate: Self { Self(rawValue: "promotedDate") }
            public static var appStoreVersionExperiment: Self { Self(rawValue: "appStoreVersionExperiment") }
            public static var appStoreVersionExperimentV2: Self { Self(rawValue: "appStoreVersionExperimentV2") }
            public static var appStoreVersionExperimentTreatmentLocalizations: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Filter, [AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperiments
    public static var appStoreVersionExperiments: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.FieldsAppStoreVersionExperiments]?> {
        .init(Relation(key: "fields[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatments
    public static var appStoreVersionExperimentTreatments: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.FieldsAppStoreVersionExperimentTreatments]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatments]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.LimitValue {
    /// maximum number of related controlVersions returned (when they are included)
    public static var controlVersions: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[controlVersions]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appStoreVersionExperimentTreatments returned (when they are included)
    public static var appStoreVersionExperimentTreatments: RelationKey<AppStoreVersionsAppStoreVersionExperimentsV2GetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionExperimentTreatments]"))
    }
}
