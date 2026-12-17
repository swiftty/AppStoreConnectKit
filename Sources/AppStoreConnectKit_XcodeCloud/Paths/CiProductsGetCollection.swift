import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiProductsGetCollection: Endpoint {
    public typealias Response = CiProductsResponse

    public var path: String {
        return "/v1/ciProducts"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[productType]", value: parameters.filter[.productType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[app]", value: parameters.filter[.app]?.joined(separator: ",")),
            URLQueryItem(name: "fields[ciProducts]", value: parameters.fields[.ciProducts]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[bundleIds]", value: parameters.fields[.bundleIds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmRepositories]", value: parameters.fields[.scmRepositories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[primaryRepositories]", value: parameters.limit[.primaryRepositories].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of CiProducts
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiProductsResponse.self, from: data)
        case 400, 401, 403, 429:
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

        public struct FilterProductType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var app: Self { Self(rawValue: "APP") }
            public static var framework: Self { Self(rawValue: "FRAMEWORK") }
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

        public struct FieldsBundleIds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var identifier: Self { Self(rawValue: "identifier") }
            public static var seedId: Self { Self(rawValue: "seedId") }
            public static var profiles: Self { Self(rawValue: "profiles") }
            public static var bundleIdCapabilities: Self { Self(rawValue: "bundleIdCapabilities") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsScmRepositories: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var lastAccessedDate: Self { Self(rawValue: "lastAccessedDate") }
            public static var httpCloneUrl: Self { Self(rawValue: "httpCloneUrl") }
            public static var sshCloneUrl: Self { Self(rawValue: "sshCloneUrl") }
            public static var ownerName: Self { Self(rawValue: "ownerName") }
            public static var repositoryName: Self { Self(rawValue: "repositoryName") }
            public static var scmProvider: Self { Self(rawValue: "scmProvider") }
            public static var defaultBranch: Self { Self(rawValue: "defaultBranch") }
            public static var gitReferences: Self { Self(rawValue: "gitReferences") }
            public static var pullRequests: Self { Self(rawValue: "pullRequests") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var app: Self { Self(rawValue: "app") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var primaryRepositories: Self { Self(rawValue: "primaryRepositories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.Filter {
    /// filter by attribute 'productType'
    public static var productType: RelationKey<CiProductsGetCollection.Parameters.Filter, [CiProductsGetCollection.Parameters.FilterProductType]?> {
        .init(Relation(key: "filter[productType]"))
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'app'
    public static var app: RelationKey<CiProductsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[app]"))
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type ciProducts
    public static var ciProducts: RelationKey<CiProductsGetCollection.Parameters.Fields, [CiProductsGetCollection.Parameters.FieldsCiProducts]?> {
        .init(Relation(key: "fields[ciProducts]"))
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<CiProductsGetCollection.Parameters.Fields, [CiProductsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type bundleIds
    public static var bundleIds: RelationKey<CiProductsGetCollection.Parameters.Fields, [CiProductsGetCollection.Parameters.FieldsBundleIds]?> {
        .init(Relation(key: "fields[bundleIds]"))
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type scmRepositories
    public static var scmRepositories: RelationKey<CiProductsGetCollection.Parameters.Fields, [CiProductsGetCollection.Parameters.FieldsScmRepositories]?> {
        .init(Relation(key: "fields[scmRepositories]"))
    }
}

extension RelationKey where Group == CiProductsGetCollection.Parameters.LimitValue {
    /// maximum number of related primaryRepositories returned (when they are included)
    public static var primaryRepositories: RelationKey<CiProductsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[primaryRepositories]"))
    }
}
