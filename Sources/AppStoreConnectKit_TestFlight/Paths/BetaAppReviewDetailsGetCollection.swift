import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaAppReviewDetailsGetCollection: Endpoint {
    public typealias Response = BetaAppReviewDetailsResponse

    public var path: String {
        return "/v1/betaAppReviewDetails"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[app]", value: parameters.filter[.app].joined(separator: ",")),
            URLQueryItem(name: "fields[betaAppReviewDetails]", value: parameters.fields[.betaAppReviewDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of BetaAppReviewDetails
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaAppReviewDetailsResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.limit = limit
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

        public enum Include: String, Hashable, Codable, Sendable {
            case app
        }
    }
}

extension RelationKey where Group == BetaAppReviewDetailsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'app'
    public static var app: RelationKey<BetaAppReviewDetailsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[app]"))
    }
}

extension RelationKey where Group == BetaAppReviewDetailsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppReviewDetails
    public static var betaAppReviewDetails: RelationKey<BetaAppReviewDetailsGetCollection.Parameters.Fields, [BetaAppReviewDetailsGetCollection.Parameters.FieldsBetaAppReviewDetails]?> {
        .init(Relation(key: "fields[betaAppReviewDetails]"))
    }
}

extension RelationKey where Group == BetaAppReviewDetailsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<BetaAppReviewDetailsGetCollection.Parameters.Fields, [BetaAppReviewDetailsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}
