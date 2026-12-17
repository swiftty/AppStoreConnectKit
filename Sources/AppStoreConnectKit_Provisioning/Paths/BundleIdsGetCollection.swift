import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BundleIdsGetCollection: Endpoint {
    public typealias Response = BundleIdsResponse

    public var path: String {
        return "/v1/bundleIds"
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
            URLQueryItem(name: "filter[platform]", value: parameters.filter[.platform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[identifier]", value: parameters.filter[.identifier]?.joined(separator: ",")),
            URLQueryItem(name: "filter[seedId]", value: parameters.filter[.seedId]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[bundleIds]", value: parameters.fields[.bundleIds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[profiles]", value: parameters.fields[.profiles]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[bundleIdCapabilities]", value: parameters.fields[.bundleIdCapabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[bundleIdCapabilities]", value: parameters.limit[.bundleIdCapabilities].map { String($0) }),
            URLQueryItem(name: "limit[profiles]", value: parameters.limit[.profiles].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of BundleIds
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BundleIdsResponse.self, from: data)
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

        public struct FilterPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOS: Self { Self(rawValue: "IOS") }
            public static var macOS: Self { Self(rawValue: "MAC_OS") }
            public static var universal: Self { Self(rawValue: "UNIVERSAL") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var platformDesc: Self { Self(rawValue: "-platform") }
            public static var identifier: Self { Self(rawValue: "identifier") }
            public static var identifierDesc: Self { Self(rawValue: "-identifier") }
            public static var seedId: Self { Self(rawValue: "seedId") }
            public static var seedIdDesc: Self { Self(rawValue: "-seedId") }
            public static var id: Self { Self(rawValue: "id") }
            public static var iDDesc: Self { Self(rawValue: "-id") }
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

        public struct FieldsProfiles: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var profileType: Self { Self(rawValue: "profileType") }
            public static var profileState: Self { Self(rawValue: "profileState") }
            public static var profileContent: Self { Self(rawValue: "profileContent") }
            public static var uuid: Self { Self(rawValue: "uuid") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var devices: Self { Self(rawValue: "devices") }
            public static var certificates: Self { Self(rawValue: "certificates") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBundleIdCapabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var capabilityType: Self { Self(rawValue: "capabilityType") }
            public static var settings: Self { Self(rawValue: "settings") }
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
            public static var profiles: Self { Self(rawValue: "profiles") }
            public static var bundleIdCapabilities: Self { Self(rawValue: "bundleIdCapabilities") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<BundleIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Filter {
    /// filter by attribute 'platform'
    public static var platform: RelationKey<BundleIdsGetCollection.Parameters.Filter, [BundleIdsGetCollection.Parameters.FilterPlatform]?> {
        .init(Relation(key: "filter[platform]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Filter {
    /// filter by attribute 'identifier'
    public static var identifier: RelationKey<BundleIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[identifier]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Filter {
    /// filter by attribute 'seedId'
    public static var seedId: RelationKey<BundleIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[seedId]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<BundleIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type bundleIds
    public static var bundleIds: RelationKey<BundleIdsGetCollection.Parameters.Fields, [BundleIdsGetCollection.Parameters.FieldsBundleIds]?> {
        .init(Relation(key: "fields[bundleIds]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type profiles
    public static var profiles: RelationKey<BundleIdsGetCollection.Parameters.Fields, [BundleIdsGetCollection.Parameters.FieldsProfiles]?> {
        .init(Relation(key: "fields[profiles]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type bundleIdCapabilities
    public static var bundleIdCapabilities: RelationKey<BundleIdsGetCollection.Parameters.Fields, [BundleIdsGetCollection.Parameters.FieldsBundleIdCapabilities]?> {
        .init(Relation(key: "fields[bundleIdCapabilities]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<BundleIdsGetCollection.Parameters.Fields, [BundleIdsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.LimitValue {
    /// maximum number of related bundleIdCapabilities returned (when they are included)
    public static var bundleIdCapabilities: RelationKey<BundleIdsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[bundleIdCapabilities]"))
    }
}

extension RelationKey where Group == BundleIdsGetCollection.Parameters.LimitValue {
    /// maximum number of related profiles returned (when they are included)
    public static var profiles: RelationKey<BundleIdsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[profiles]"))
    }
}
