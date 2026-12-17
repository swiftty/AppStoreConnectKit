import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct PreReleaseVersionsGetCollection: Endpoint {
    public typealias Response = PreReleaseVersionsResponse

    public var path: String {
        return "/v1/preReleaseVersions"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[builds.buildAudienceType]", value: parameters.filter[.buildsBuildAudienceType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[builds.expired]", value: parameters.filter[.buildsExpired]?.joined(separator: ",")),
            URLQueryItem(name: "filter[builds.processingState]", value: parameters.filter[.buildsProcessingState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[builds.version]", value: parameters.filter[.buildsVersion]?.joined(separator: ",")),
            URLQueryItem(name: "filter[platform]", value: parameters.filter[.platform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[version]", value: parameters.filter[.version]?.joined(separator: ",")),
            URLQueryItem(name: "filter[app]", value: parameters.filter[.app]?.joined(separator: ",")),
            URLQueryItem(name: "filter[builds]", value: parameters.filter[.builds]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[preReleaseVersions]", value: parameters.fields[.preReleaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[builds]", value: parameters.limit[.builds].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of PreReleaseVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(PreReleaseVersionsResponse.self, from: data)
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

        public struct FilterBuildsBuildAudienceType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var internalOnly: Self { Self(rawValue: "INTERNAL_ONLY") }
            public static var appStoreEligible: Self { Self(rawValue: "APP_STORE_ELIGIBLE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterBuildsProcessingState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var versionDesc: Self { Self(rawValue: "-version") }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var builds: Self { Self(rawValue: "builds") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by attribute 'builds.buildAudienceType'
    public static var buildsBuildAudienceType: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [PreReleaseVersionsGetCollection.Parameters.FilterBuildsBuildAudienceType]?> {
        .init(Relation(key: "filter[builds.buildAudienceType]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by attribute 'builds.expired'
    public static var buildsExpired: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[builds.expired]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by attribute 'builds.processingState'
    public static var buildsProcessingState: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [PreReleaseVersionsGetCollection.Parameters.FilterBuildsProcessingState]?> {
        .init(Relation(key: "filter[builds.processingState]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by attribute 'builds.version'
    public static var buildsVersion: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[builds.version]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by attribute 'platform'
    public static var platform: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [PreReleaseVersionsGetCollection.Parameters.FilterPlatform]?> {
        .init(Relation(key: "filter[platform]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by attribute 'version'
    public static var version: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[version]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'app'
    public static var app: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[app]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'builds'
    public static var builds: RelationKey<PreReleaseVersionsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[builds]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type preReleaseVersions
    public static var preReleaseVersions: RelationKey<PreReleaseVersionsGetCollection.Parameters.Fields, [PreReleaseVersionsGetCollection.Parameters.FieldsPreReleaseVersions]?> {
        .init(Relation(key: "fields[preReleaseVersions]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<PreReleaseVersionsGetCollection.Parameters.Fields, [PreReleaseVersionsGetCollection.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<PreReleaseVersionsGetCollection.Parameters.Fields, [PreReleaseVersionsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == PreReleaseVersionsGetCollection.Parameters.LimitValue {
    /// maximum number of related builds returned (when they are included)
    public static var builds: RelationKey<PreReleaseVersionsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[builds]"))
    }
}
