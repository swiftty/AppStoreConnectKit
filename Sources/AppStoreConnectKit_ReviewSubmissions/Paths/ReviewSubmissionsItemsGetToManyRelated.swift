import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct ReviewSubmissionsItemsGetToManyRelated: Endpoint {
    public typealias Response = ReviewSubmissionItemsResponse

    public var path: String {
        return "/v1/reviewSubmissions/\(id)/items"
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
            URLQueryItem(name: "fields[reviewSubmissionItems]", value: parameters.fields[.reviewSubmissionItems]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPageVersions]", value: parameters.fields[.appCustomProductPageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperiments]", value: parameters.fields[.appStoreVersionExperiments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEvents]", value: parameters.fields[.appEvents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryImages]", value: parameters.fields[.appAssetLibraryImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryVideos]", value: parameters.fields[.appAssetLibraryVideos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersions]", value: parameters.fields[.backgroundAssetVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementVersions]", value: parameters.fields[.gameCenterAchievementVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivityVersions]", value: parameters.fields[.gameCenterActivityVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeVersions]", value: parameters.fields[.gameCenterChallengeVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSetVersions]", value: parameters.fields[.gameCenterLeaderboardSetVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardVersions]", value: parameters.fields[.gameCenterLeaderboardVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseVersions]", value: parameters.fields[.inAppPurchaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionVersions]", value: parameters.fields[.subscriptionVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroupVersions]", value: parameters.fields[.subscriptionGroupVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionMessageVersions]", value: parameters.fields[.retentionMessageVersions]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of ReviewSubmissionItems
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(ReviewSubmissionItemsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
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

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsReviewSubmissionItems: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appCustomProductPageVersion: Self { Self(rawValue: "appCustomProductPageVersion") }
            public static var appStoreVersionExperiment: Self { Self(rawValue: "appStoreVersionExperiment") }
            public static var appStoreVersionExperimentV2: Self { Self(rawValue: "appStoreVersionExperimentV2") }
            public static var appEvent: Self { Self(rawValue: "appEvent") }
            public static var appAssetLibraryImage: Self { Self(rawValue: "appAssetLibraryImage") }
            public static var appAssetLibraryVideo: Self { Self(rawValue: "appAssetLibraryVideo") }
            public static var backgroundAssetVersion: Self { Self(rawValue: "backgroundAssetVersion") }
            public static var gameCenterAchievementVersion: Self { Self(rawValue: "gameCenterAchievementVersion") }
            public static var gameCenterActivityVersion: Self { Self(rawValue: "gameCenterActivityVersion") }
            public static var gameCenterChallengeVersion: Self { Self(rawValue: "gameCenterChallengeVersion") }
            public static var gameCenterLeaderboardSetVersion: Self { Self(rawValue: "gameCenterLeaderboardSetVersion") }
            public static var gameCenterLeaderboardVersion: Self { Self(rawValue: "gameCenterLeaderboardVersion") }
            public static var inAppPurchaseVersion: Self { Self(rawValue: "inAppPurchaseVersion") }
            public static var subscriptionVersion: Self { Self(rawValue: "subscriptionVersion") }
            public static var subscriptionGroupVersion: Self { Self(rawValue: "subscriptionGroupVersion") }
            public static var retentionMessageVersion: Self { Self(rawValue: "retentionMessageVersion") }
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

        public struct FieldsAppCustomProductPageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var deepLink: Self { Self(rawValue: "deepLink") }
            public static var appCustomProductPage: Self { Self(rawValue: "appCustomProductPage") }
            public static var appCustomProductPageLocalizations: Self { Self(rawValue: "appCustomProductPageLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperiments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var trafficProportion: Self { Self(rawValue: "trafficProportion") }
            public static var state: Self { Self(rawValue: "state") }
            public static var reviewRequired: Self { Self(rawValue: "reviewRequired") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreVersionExperimentTreatments: Self { Self(rawValue: "appStoreVersionExperimentTreatments") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var app: Self { Self(rawValue: "app") }
            public static var latestControlVersion: Self { Self(rawValue: "latestControlVersion") }
            public static var controlVersions: Self { Self(rawValue: "controlVersions") }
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

        public struct FieldsAppAssetLibraryImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var category: Self { Self(rawValue: "category") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var specId: Self { Self(rawValue: "specId") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppAssetLibraryVideos: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var category: Self { Self(rawValue: "category") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var previewFrameImage: Self { Self(rawValue: "previewFrameImage") }
            public static var previewFrameTimeCode: Self { Self(rawValue: "previewFrameTimeCode") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var specId: Self { Self(rawValue: "specId") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var videoAsset: Self { Self(rawValue: "videoAsset") }
            public static var placements: Self { Self(rawValue: "placements") }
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

        public struct FieldsGameCenterAchievementVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var achievement: Self { Self(rawValue: "achievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterActivityVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var fallbackUrl: Self { Self(rawValue: "fallbackUrl") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var defaultImage: Self { Self(rawValue: "defaultImage") }
            public static var releases: Self { Self(rawValue: "releases") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterChallengeVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var challenge: Self { Self(rawValue: "challenge") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var defaultImage: Self { Self(rawValue: "defaultImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSetVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var leaderboardSet: Self { Self(rawValue: "leaderboardSet") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var leaderboard: Self { Self(rawValue: "leaderboard") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var inAppPurchase: Self { Self(rawValue: "inAppPurchase") }
            public static var image: Self { Self(rawValue: "image") }
            public static var images: Self { Self(rawValue: "images") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var image: Self { Self(rawValue: "image") }
            public static var images: Self { Self(rawValue: "images") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionGroupVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscriptionGroup: Self { Self(rawValue: "subscriptionGroup") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRetentionMessageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var retentionMessage: Self { Self(rawValue: "retentionMessage") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var placement: Self { Self(rawValue: "placement") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appCustomProductPageVersion: Self { Self(rawValue: "appCustomProductPageVersion") }
            public static var appStoreVersionExperiment: Self { Self(rawValue: "appStoreVersionExperiment") }
            public static var appStoreVersionExperimentV2: Self { Self(rawValue: "appStoreVersionExperimentV2") }
            public static var appEvent: Self { Self(rawValue: "appEvent") }
            public static var appAssetLibraryImage: Self { Self(rawValue: "appAssetLibraryImage") }
            public static var appAssetLibraryVideo: Self { Self(rawValue: "appAssetLibraryVideo") }
            public static var backgroundAssetVersion: Self { Self(rawValue: "backgroundAssetVersion") }
            public static var gameCenterAchievementVersion: Self { Self(rawValue: "gameCenterAchievementVersion") }
            public static var gameCenterActivityVersion: Self { Self(rawValue: "gameCenterActivityVersion") }
            public static var gameCenterChallengeVersion: Self { Self(rawValue: "gameCenterChallengeVersion") }
            public static var gameCenterLeaderboardSetVersion: Self { Self(rawValue: "gameCenterLeaderboardSetVersion") }
            public static var gameCenterLeaderboardVersion: Self { Self(rawValue: "gameCenterLeaderboardVersion") }
            public static var inAppPurchaseVersion: Self { Self(rawValue: "inAppPurchaseVersion") }
            public static var subscriptionVersion: Self { Self(rawValue: "subscriptionVersion") }
            public static var subscriptionGroupVersion: Self { Self(rawValue: "subscriptionGroupVersion") }
            public static var retentionMessageVersion: Self { Self(rawValue: "retentionMessageVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type reviewSubmissionItems
    public static var reviewSubmissionItems: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsReviewSubmissionItems]?> {
        .init(Relation(key: "fields[reviewSubmissionItems]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageVersions
    public static var appCustomProductPageVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsAppCustomProductPageVersions]?> {
        .init(Relation(key: "fields[appCustomProductPageVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperiments
    public static var appStoreVersionExperiments: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsAppStoreVersionExperiments]?> {
        .init(Relation(key: "fields[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEvents
    public static var appEvents: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsAppEvents]?> {
        .init(Relation(key: "fields[appEvents]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryImages
    public static var appAssetLibraryImages: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsAppAssetLibraryImages]?> {
        .init(Relation(key: "fields[appAssetLibraryImages]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryVideos
    public static var appAssetLibraryVideos: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsAppAssetLibraryVideos]?> {
        .init(Relation(key: "fields[appAssetLibraryVideos]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersions
    public static var backgroundAssetVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsBackgroundAssetVersions]?> {
        .init(Relation(key: "fields[backgroundAssetVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementVersions
    public static var gameCenterAchievementVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsGameCenterAchievementVersions]?> {
        .init(Relation(key: "fields[gameCenterAchievementVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivityVersions
    public static var gameCenterActivityVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsGameCenterActivityVersions]?> {
        .init(Relation(key: "fields[gameCenterActivityVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeVersions
    public static var gameCenterChallengeVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsGameCenterChallengeVersions]?> {
        .init(Relation(key: "fields[gameCenterChallengeVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetVersions
    public static var gameCenterLeaderboardSetVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardSetVersions]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardVersions
    public static var gameCenterLeaderboardVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardVersions]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseVersions
    public static var inAppPurchaseVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsInAppPurchaseVersions]?> {
        .init(Relation(key: "fields[inAppPurchaseVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionVersions
    public static var subscriptionVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsSubscriptionVersions]?> {
        .init(Relation(key: "fields[subscriptionVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroupVersions
    public static var subscriptionGroupVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsSubscriptionGroupVersions]?> {
        .init(Relation(key: "fields[subscriptionGroupVersions]"))
    }
}

extension RelationKey where Group == ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessageVersions
    public static var retentionMessageVersions: RelationKey<ReviewSubmissionsItemsGetToManyRelated.Parameters.Fields, [ReviewSubmissionsItemsGetToManyRelated.Parameters.FieldsRetentionMessageVersions]?> {
        .init(Relation(key: "fields[retentionMessageVersions]"))
    }
}
