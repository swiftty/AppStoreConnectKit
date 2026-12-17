import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAppInfosGetToManyRelated: Endpoint {
    public typealias Response = AppInfosResponse

    public var path: String {
        return "/v1/apps/\(id)/appInfos"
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
            URLQueryItem(name: "fields[appInfos]", value: parameters.fields[.appInfos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ageRatingDeclarations]", value: parameters.fields[.ageRatingDeclarations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appInfoLocalizations]", value: parameters.fields[.appInfoLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCategories]", value: parameters.fields[.appCategories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appInfoLocalizations]", value: parameters.limit[.appInfoLocalizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppInfos
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppInfosResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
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

        public struct FieldsAppInfos: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreState: Self { Self(rawValue: "appStoreState") }
            public static var state: Self { Self(rawValue: "state") }
            public static var appStoreAgeRating: Self { Self(rawValue: "appStoreAgeRating") }
            public static var australiaAgeRating: Self { Self(rawValue: "australiaAgeRating") }
            public static var brazilAgeRating: Self { Self(rawValue: "brazilAgeRating") }
            public static var brazilAgeRatingV2: Self { Self(rawValue: "brazilAgeRatingV2") }
            public static var franceAgeRating: Self { Self(rawValue: "franceAgeRating") }
            public static var koreaAgeRating: Self { Self(rawValue: "koreaAgeRating") }
            public static var app: Self { Self(rawValue: "app") }
            public static var ageRatingDeclaration: Self { Self(rawValue: "ageRatingDeclaration") }
            public static var appInfoLocalizations: Self { Self(rawValue: "appInfoLocalizations") }
            public static var primaryCategory: Self { Self(rawValue: "primaryCategory") }
            public static var primarySubcategoryOne: Self { Self(rawValue: "primarySubcategoryOne") }
            public static var primarySubcategoryTwo: Self { Self(rawValue: "primarySubcategoryTwo") }
            public static var secondaryCategory: Self { Self(rawValue: "secondaryCategory") }
            public static var secondarySubcategoryOne: Self { Self(rawValue: "secondarySubcategoryOne") }
            public static var secondarySubcategoryTwo: Self { Self(rawValue: "secondarySubcategoryTwo") }
            public static var territoryAgeRatings: Self { Self(rawValue: "territoryAgeRatings") }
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

        public struct FieldsAgeRatingDeclarations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var advertising: Self { Self(rawValue: "advertising") }
            public static var alcoholTobaccoOrDrugUseOrReferences: Self { Self(rawValue: "alcoholTobaccoOrDrugUseOrReferences") }
            public static var contests: Self { Self(rawValue: "contests") }
            public static var datingAndRelationships: Self { Self(rawValue: "datingAndRelationships") }
            public static var gambling: Self { Self(rawValue: "gambling") }
            public static var gamblingSimulated: Self { Self(rawValue: "gamblingSimulated") }
            public static var gunsOrOtherWeapons: Self { Self(rawValue: "gunsOrOtherWeapons") }
            public static var healthOrWellnessTopics: Self { Self(rawValue: "healthOrWellnessTopics") }
            public static var kidsAgeBand: Self { Self(rawValue: "kidsAgeBand") }
            public static var lootBox: Self { Self(rawValue: "lootBox") }
            public static var medicalOrTreatmentInformation: Self { Self(rawValue: "medicalOrTreatmentInformation") }
            public static var messagingAndChat: Self { Self(rawValue: "messagingAndChat") }
            public static var parentalControls: Self { Self(rawValue: "parentalControls") }
            public static var profanityOrCrudeHumor: Self { Self(rawValue: "profanityOrCrudeHumor") }
            public static var ageAssurance: Self { Self(rawValue: "ageAssurance") }
            public static var sexualContentGraphicAndNudity: Self { Self(rawValue: "sexualContentGraphicAndNudity") }
            public static var sexualContentOrNudity: Self { Self(rawValue: "sexualContentOrNudity") }
            public static var sharedLocation: Self { Self(rawValue: "sharedLocation") }
            public static var socialMedia: Self { Self(rawValue: "socialMedia") }
            public static var socialMediaAgeRestricted: Self { Self(rawValue: "socialMediaAgeRestricted") }
            public static var horrorOrFearThemes: Self { Self(rawValue: "horrorOrFearThemes") }
            public static var matureOrSuggestiveThemes: Self { Self(rawValue: "matureOrSuggestiveThemes") }
            public static var unrestrictedWebAccess: Self { Self(rawValue: "unrestrictedWebAccess") }
            public static var userGeneratedContent: Self { Self(rawValue: "userGeneratedContent") }
            public static var violenceCartoonOrFantasy: Self { Self(rawValue: "violenceCartoonOrFantasy") }
            public static var violenceRealisticProlongedGraphicOrSadistic: Self { Self(rawValue: "violenceRealisticProlongedGraphicOrSadistic") }
            public static var violenceRealistic: Self { Self(rawValue: "violenceRealistic") }
            public static var ageRatingOverride: Self { Self(rawValue: "ageRatingOverride") }
            public static var ageRatingOverrideV2: Self { Self(rawValue: "ageRatingOverrideV2") }
            public static var koreaAgeRatingOverride: Self { Self(rawValue: "koreaAgeRatingOverride") }
            public static var gracRatingClassificationNumber: Self { Self(rawValue: "gracRatingClassificationNumber") }
            public static var developerAgeRatingInfoUrl: Self { Self(rawValue: "developerAgeRatingInfoUrl") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppInfoLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var subtitle: Self { Self(rawValue: "subtitle") }
            public static var privacyPolicyUrl: Self { Self(rawValue: "privacyPolicyUrl") }
            public static var privacyChoicesUrl: Self { Self(rawValue: "privacyChoicesUrl") }
            public static var privacyPolicyText: Self { Self(rawValue: "privacyPolicyText") }
            public static var appInfo: Self { Self(rawValue: "appInfo") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCategories: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var platforms: Self { Self(rawValue: "platforms") }
            public static var subcategories: Self { Self(rawValue: "subcategories") }
            public static var parent: Self { Self(rawValue: "parent") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var app: Self { Self(rawValue: "app") }
            public static var ageRatingDeclaration: Self { Self(rawValue: "ageRatingDeclaration") }
            public static var appInfoLocalizations: Self { Self(rawValue: "appInfoLocalizations") }
            public static var primaryCategory: Self { Self(rawValue: "primaryCategory") }
            public static var primarySubcategoryOne: Self { Self(rawValue: "primarySubcategoryOne") }
            public static var primarySubcategoryTwo: Self { Self(rawValue: "primarySubcategoryTwo") }
            public static var secondaryCategory: Self { Self(rawValue: "secondaryCategory") }
            public static var secondarySubcategoryOne: Self { Self(rawValue: "secondarySubcategoryOne") }
            public static var secondarySubcategoryTwo: Self { Self(rawValue: "secondarySubcategoryTwo") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsAppInfosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appInfos
    public static var appInfos: RelationKey<AppsAppInfosGetToManyRelated.Parameters.Fields, [AppsAppInfosGetToManyRelated.Parameters.FieldsAppInfos]?> {
        .init(Relation(key: "fields[appInfos]"))
    }
}

extension RelationKey where Group == AppsAppInfosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<AppsAppInfosGetToManyRelated.Parameters.Fields, [AppsAppInfosGetToManyRelated.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == AppsAppInfosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ageRatingDeclarations
    public static var ageRatingDeclarations: RelationKey<AppsAppInfosGetToManyRelated.Parameters.Fields, [AppsAppInfosGetToManyRelated.Parameters.FieldsAgeRatingDeclarations]?> {
        .init(Relation(key: "fields[ageRatingDeclarations]"))
    }
}

extension RelationKey where Group == AppsAppInfosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appInfoLocalizations
    public static var appInfoLocalizations: RelationKey<AppsAppInfosGetToManyRelated.Parameters.Fields, [AppsAppInfosGetToManyRelated.Parameters.FieldsAppInfoLocalizations]?> {
        .init(Relation(key: "fields[appInfoLocalizations]"))
    }
}

extension RelationKey where Group == AppsAppInfosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCategories
    public static var appCategories: RelationKey<AppsAppInfosGetToManyRelated.Parameters.Fields, [AppsAppInfosGetToManyRelated.Parameters.FieldsAppCategories]?> {
        .init(Relation(key: "fields[appCategories]"))
    }
}

extension RelationKey where Group == AppsAppInfosGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appInfoLocalizations returned (when they are included)
    public static var appInfoLocalizations: RelationKey<AppsAppInfosGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appInfoLocalizations]"))
    }
}
