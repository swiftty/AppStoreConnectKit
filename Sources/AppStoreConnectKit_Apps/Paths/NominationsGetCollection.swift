import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct NominationsGetCollection: Endpoint {
    public typealias Response = NominationsResponse

    public var path: String {
        return "/v1/nominations"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[type]", value: parameters.filter[.type]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state].map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[hasInAppEvents]", value: parameters.filter[.hasInAppEvents]?.joined(separator: ",")),
            URLQueryItem(name: "filter[relatedApps]", value: parameters.filter[.relatedApps]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[nominations]", value: parameters.fields[.nominations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[actors]", value: parameters.fields[.actors]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEvents]", value: parameters.fields[.appEvents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[inAppEvents]", value: parameters.limit[.inAppEvents].map { String($0) }),
            URLQueryItem(name: "limit[relatedApps]", value: parameters.limit[.relatedApps].map { String($0) }),
            URLQueryItem(name: "limit[supportedTerritories]", value: parameters.limit[.supportedTerritories].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Nominations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(NominationsResponse.self, from: data)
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

        public struct FilterType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appLaunch: Self { Self(rawValue: "APP_LAUNCH") }
            public static var appEnhancements: Self { Self(rawValue: "APP_ENHANCEMENTS") }
            public static var newContent: Self { Self(rawValue: "NEW_CONTENT") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var draft: Self { Self(rawValue: "DRAFT") }
            public static var submitted: Self { Self(rawValue: "SUBMITTED") }
            public static var archived: Self { Self(rawValue: "ARCHIVED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var lastModifiedDateDesc: Self { Self(rawValue: "-lastModifiedDate") }
            public static var publishStartDate: Self { Self(rawValue: "publishStartDate") }
            public static var publishStartDateDesc: Self { Self(rawValue: "-publishStartDate") }
            public static var publishEndDate: Self { Self(rawValue: "publishEndDate") }
            public static var publishEndDateDesc: Self { Self(rawValue: "-publishEndDate") }
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var type: Self { Self(rawValue: "type") }
            public static var typeDesc: Self { Self(rawValue: "-type") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsNominations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var type: Self { Self(rawValue: "type") }
            public static var description: Self { Self(rawValue: "description") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var submittedDate: Self { Self(rawValue: "submittedDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var publishStartDate: Self { Self(rawValue: "publishStartDate") }
            public static var publishEndDate: Self { Self(rawValue: "publishEndDate") }
            public static var deviceFamilies: Self { Self(rawValue: "deviceFamilies") }
            public static var locales: Self { Self(rawValue: "locales") }
            public static var supplementalMaterialsUris: Self { Self(rawValue: "supplementalMaterialsUris") }
            public static var hasInAppEvents: Self { Self(rawValue: "hasInAppEvents") }
            public static var launchInSelectMarketsFirst: Self { Self(rawValue: "launchInSelectMarketsFirst") }
            public static var notes: Self { Self(rawValue: "notes") }
            public static var preOrderEnabled: Self { Self(rawValue: "preOrderEnabled") }
            public static var relatedApps: Self { Self(rawValue: "relatedApps") }
            public static var createdByActor: Self { Self(rawValue: "createdByActor") }
            public static var lastModifiedByActor: Self { Self(rawValue: "lastModifiedByActor") }
            public static var submittedByActor: Self { Self(rawValue: "submittedByActor") }
            public static var inAppEvents: Self { Self(rawValue: "inAppEvents") }
            public static var supportedTerritories: Self { Self(rawValue: "supportedTerritories") }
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

        public struct FieldsActors: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var actorType: Self { Self(rawValue: "actorType") }
            public static var userFirstName: Self { Self(rawValue: "userFirstName") }
            public static var userLastName: Self { Self(rawValue: "userLastName") }
            public static var userEmail: Self { Self(rawValue: "userEmail") }
            public static var apiKeyId: Self { Self(rawValue: "apiKeyId") }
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

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var relatedApps: Self { Self(rawValue: "relatedApps") }
            public static var createdByActor: Self { Self(rawValue: "createdByActor") }
            public static var lastModifiedByActor: Self { Self(rawValue: "lastModifiedByActor") }
            public static var submittedByActor: Self { Self(rawValue: "submittedByActor") }
            public static var inAppEvents: Self { Self(rawValue: "inAppEvents") }
            public static var supportedTerritories: Self { Self(rawValue: "supportedTerritories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Filter {
    /// filter by attribute 'type'
    public static var type: RelationKey<NominationsGetCollection.Parameters.Filter, [NominationsGetCollection.Parameters.FilterType]?> {
        .init(Relation(key: "filter[type]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<NominationsGetCollection.Parameters.Filter, [NominationsGetCollection.Parameters.FilterState]> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Filter {
    /// filter by attribute 'hasInAppEvents'
    public static var hasInAppEvents: RelationKey<NominationsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[hasInAppEvents]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'relatedApps'
    public static var relatedApps: RelationKey<NominationsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[relatedApps]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type nominations
    public static var nominations: RelationKey<NominationsGetCollection.Parameters.Fields, [NominationsGetCollection.Parameters.FieldsNominations]?> {
        .init(Relation(key: "fields[nominations]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<NominationsGetCollection.Parameters.Fields, [NominationsGetCollection.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type actors
    public static var actors: RelationKey<NominationsGetCollection.Parameters.Fields, [NominationsGetCollection.Parameters.FieldsActors]?> {
        .init(Relation(key: "fields[actors]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appEvents
    public static var appEvents: RelationKey<NominationsGetCollection.Parameters.Fields, [NominationsGetCollection.Parameters.FieldsAppEvents]?> {
        .init(Relation(key: "fields[appEvents]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<NominationsGetCollection.Parameters.Fields, [NominationsGetCollection.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.LimitValue {
    /// maximum number of related inAppEvents returned (when they are included)
    public static var inAppEvents: RelationKey<NominationsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[inAppEvents]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.LimitValue {
    /// maximum number of related relatedApps returned (when they are included)
    public static var relatedApps: RelationKey<NominationsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[relatedApps]"))
    }
}

extension RelationKey where Group == NominationsGetCollection.Parameters.LimitValue {
    /// maximum number of related supportedTerritories returned (when they are included)
    public static var supportedTerritories: RelationKey<NominationsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[supportedTerritories]"))
    }
}
