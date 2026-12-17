import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaGroupsGetCollection: Endpoint {
    public typealias Response = BetaGroupsResponse

    public var path: String {
        return "/v1/betaGroups"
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
            URLQueryItem(name: "filter[isInternalGroup]", value: parameters.filter[.isInternalGroup]?.joined(separator: ",")),
            URLQueryItem(name: "filter[publicLinkEnabled]", value: parameters.filter[.publicLinkEnabled]?.joined(separator: ",")),
            URLQueryItem(name: "filter[publicLinkLimitEnabled]", value: parameters.filter[.publicLinkLimitEnabled]?.joined(separator: ",")),
            URLQueryItem(name: "filter[publicLink]", value: parameters.filter[.publicLink]?.joined(separator: ",")),
            URLQueryItem(name: "filter[app]", value: parameters.filter[.app]?.joined(separator: ",")),
            URLQueryItem(name: "filter[builds]", value: parameters.filter[.builds]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaGroups]", value: parameters.fields[.betaGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaTesters]", value: parameters.fields[.betaTesters]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaRecruitmentCriteria]", value: parameters.fields[.betaRecruitmentCriteria]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[betaTesters]", value: parameters.limit[.betaTesters].map { String($0) }),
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

    /// - 200: List of BetaGroups
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaGroupsResponse.self, from: data)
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var createdDateDesc: Self { Self(rawValue: "-createdDate") }
            public static var publicLinkEnabled: Self { Self(rawValue: "publicLinkEnabled") }
            public static var publicLinkEnabledDesc: Self { Self(rawValue: "-publicLinkEnabled") }
            public static var publicLinkLimit: Self { Self(rawValue: "publicLinkLimit") }
            public static var publicLinkLimitDesc: Self { Self(rawValue: "-publicLinkLimit") }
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

        public struct FieldsBetaRecruitmentCriteria: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var deviceFamilyOsVersionFilters: Self { Self(rawValue: "deviceFamilyOsVersionFilters") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var app: Self { Self(rawValue: "app") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var betaTesters: Self { Self(rawValue: "betaTesters") }
            public static var betaRecruitmentCriteria: Self { Self(rawValue: "betaRecruitmentCriteria") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by attribute 'isInternalGroup'
    public static var isInternalGroup: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[isInternalGroup]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by attribute 'publicLinkEnabled'
    public static var publicLinkEnabled: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[publicLinkEnabled]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by attribute 'publicLinkLimitEnabled'
    public static var publicLinkLimitEnabled: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[publicLinkLimitEnabled]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by attribute 'publicLink'
    public static var publicLink: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[publicLink]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'app'
    public static var app: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[app]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'builds'
    public static var builds: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[builds]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<BetaGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaGroups
    public static var betaGroups: RelationKey<BetaGroupsGetCollection.Parameters.Fields, [BetaGroupsGetCollection.Parameters.FieldsBetaGroups]?> {
        .init(Relation(key: "fields[betaGroups]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<BetaGroupsGetCollection.Parameters.Fields, [BetaGroupsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<BetaGroupsGetCollection.Parameters.Fields, [BetaGroupsGetCollection.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaTesters
    public static var betaTesters: RelationKey<BetaGroupsGetCollection.Parameters.Fields, [BetaGroupsGetCollection.Parameters.FieldsBetaTesters]?> {
        .init(Relation(key: "fields[betaTesters]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaRecruitmentCriteria
    public static var betaRecruitmentCriteria: RelationKey<BetaGroupsGetCollection.Parameters.Fields, [BetaGroupsGetCollection.Parameters.FieldsBetaRecruitmentCriteria]?> {
        .init(Relation(key: "fields[betaRecruitmentCriteria]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related betaTesters returned (when they are included)
    public static var betaTesters: RelationKey<BetaGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[betaTesters]"))
    }
}

extension RelationKey where Group == BetaGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related builds returned (when they are included)
    public static var builds: RelationKey<BetaGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[builds]"))
    }
}
