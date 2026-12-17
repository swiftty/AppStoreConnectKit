import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsBackgroundAssetsGetToManyRelated: Endpoint {
    public typealias Response = BackgroundAssetsResponse

    public var path: String {
        return "/v1/apps/\(id)/backgroundAssets"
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
            URLQueryItem(name: "filter[archived]", value: parameters.filter[.archived]?.joined(separator: ",")),
            URLQueryItem(name: "filter[assetPackIdentifier]", value: parameters.filter[.assetPackIdentifier]?.joined(separator: ",")),
            URLQueryItem(name: "filter[versions.locale]", value: parameters.filter[.versionsLocale]?.joined(separator: ",")),
            URLQueryItem(name: "filter[versions.platforms]", value: parameters.filter[.versionsPlatforms]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssets]", value: parameters.fields[.backgroundAssets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersions]", value: parameters.fields[.backgroundAssetVersions]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of BackgroundAssets
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BackgroundAssetsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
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

        public struct FilterVersionsPlatforms: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
            public static var assetPackIdentifier: Self { Self(rawValue: "assetPackIdentifier") }
            public static var assetPackIdentifierDesc: Self { Self(rawValue: "-assetPackIdentifier") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var createdDateDesc: Self { Self(rawValue: "-createdDate") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBackgroundAssets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var archived: Self { Self(rawValue: "archived") }
            public static var assetPackIdentifier: Self { Self(rawValue: "assetPackIdentifier") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var usedBytes: Self { Self(rawValue: "usedBytes") }
            public static var app: Self { Self(rawValue: "app") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var internalBetaVersion: Self { Self(rawValue: "internalBetaVersion") }
            public static var externalBetaVersion: Self { Self(rawValue: "externalBetaVersion") }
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

        public struct FieldsBackgroundAssetVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var platforms: Self { Self(rawValue: "platforms") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var version: Self { Self(rawValue: "version") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var backgroundAsset: Self { Self(rawValue: "backgroundAsset") }
            public static var internalBetaRelease: Self { Self(rawValue: "internalBetaRelease") }
            public static var externalBetaRelease: Self { Self(rawValue: "externalBetaRelease") }
            public static var appStoreRelease: Self { Self(rawValue: "appStoreRelease") }
            public static var assetFile: Self { Self(rawValue: "assetFile") }
            public static var manifestFile: Self { Self(rawValue: "manifestFile") }
            public static var backgroundAssetUploadFiles: Self { Self(rawValue: "backgroundAssetUploadFiles") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var app: Self { Self(rawValue: "app") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var internalBetaVersion: Self { Self(rawValue: "internalBetaVersion") }
            public static var externalBetaVersion: Self { Self(rawValue: "externalBetaVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'archived'
    public static var archived: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[archived]"))
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'assetPackIdentifier'
    public static var assetPackIdentifier: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[assetPackIdentifier]"))
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'versions.locale'
    public static var versionsLocale: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[versions.locale]"))
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'versions.platforms'
    public static var versionsPlatforms: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Filter, [AppsBackgroundAssetsGetToManyRelated.Parameters.FilterVersionsPlatforms]?> {
        .init(Relation(key: "filter[versions.platforms]"))
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssets
    public static var backgroundAssets: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Fields, [AppsBackgroundAssetsGetToManyRelated.Parameters.FieldsBackgroundAssets]?> {
        .init(Relation(key: "fields[backgroundAssets]"))
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Fields, [AppsBackgroundAssetsGetToManyRelated.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == AppsBackgroundAssetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersions
    public static var backgroundAssetVersions: RelationKey<AppsBackgroundAssetsGetToManyRelated.Parameters.Fields, [AppsBackgroundAssetsGetToManyRelated.Parameters.FieldsBackgroundAssetVersions]?> {
        .init(Relation(key: "fields[backgroundAssetVersions]"))
    }
}
