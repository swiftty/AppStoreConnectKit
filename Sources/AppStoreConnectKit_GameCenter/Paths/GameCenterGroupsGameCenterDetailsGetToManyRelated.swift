import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterGroupsGameCenterDetailsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterDetailsResponse

    public var path: String {
        return "/v1/gameCenterGroups/\(id)/gameCenterDetails"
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
            URLQueryItem(name: "filter[gameCenterAppVersions.enabled]", value: parameters.filter[.gameCenterAppVersionsEnabled]?.joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterDetails]", value: parameters.fields[.gameCenterDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[apps]", value: parameters.fields[.apps]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAppVersions]", value: parameters.fields[.gameCenterAppVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterGroups]", value: parameters.fields[.gameCenterGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboards]", value: parameters.fields[.gameCenterLeaderboards]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSets]", value: parameters.fields[.gameCenterLeaderboardSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievements]", value: parameters.fields[.gameCenterAchievements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivities]", value: parameters.fields[.gameCenterActivities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallenges]", value: parameters.fields[.gameCenterChallenges]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementReleases]", value: parameters.fields[.gameCenterAchievementReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivityVersionReleases]", value: parameters.fields[.gameCenterActivityVersionReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeVersionReleases]", value: parameters.fields[.gameCenterChallengeVersionReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardReleases]", value: parameters.fields[.gameCenterLeaderboardReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSetReleases]", value: parameters.fields[.gameCenterLeaderboardSetReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterAppVersions]", value: parameters.limit[.gameCenterAppVersions].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboards]", value: parameters.limit[.gameCenterLeaderboards].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboardsV2]", value: parameters.limit[.gameCenterLeaderboardsV2].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboardSets]", value: parameters.limit[.gameCenterLeaderboardSets].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboardSetsV2]", value: parameters.limit[.gameCenterLeaderboardSetsV2].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterAchievements]", value: parameters.limit[.gameCenterAchievements].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterAchievementsV2]", value: parameters.limit[.gameCenterAchievementsV2].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterActivities]", value: parameters.limit[.gameCenterActivities].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterChallenges]", value: parameters.limit[.gameCenterChallenges].map { String($0) }),
            URLQueryItem(name: "limit[achievementReleases]", value: parameters.limit[.achievementReleases].map { String($0) }),
            URLQueryItem(name: "limit[activityReleases]", value: parameters.limit[.activityReleases].map { String($0) }),
            URLQueryItem(name: "limit[challengeReleases]", value: parameters.limit[.challengeReleases].map { String($0) }),
            URLQueryItem(name: "limit[leaderboardReleases]", value: parameters.limit[.leaderboardReleases].map { String($0) }),
            URLQueryItem(name: "limit[leaderboardSetReleases]", value: parameters.limit[.leaderboardSetReleases].map { String($0) }),
            URLQueryItem(name: "limit[challengesMinimumPlatformVersions]", value: parameters.limit[.challengesMinimumPlatformVersions].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterDetails
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterDetailsResponse.self, from: data)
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

        public struct FieldsGameCenterDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var arcadeEnabled: Self { Self(rawValue: "arcadeEnabled") }
            public static var challengeEnabled: Self { Self(rawValue: "challengeEnabled") }
            public static var app: Self { Self(rawValue: "app") }
            public static var gameCenterAppVersions: Self { Self(rawValue: "gameCenterAppVersions") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var gameCenterLeaderboardsV2: Self { Self(rawValue: "gameCenterLeaderboardsV2") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterLeaderboardSetsV2: Self { Self(rawValue: "gameCenterLeaderboardSetsV2") }
            public static var gameCenterAchievements: Self { Self(rawValue: "gameCenterAchievements") }
            public static var gameCenterAchievementsV2: Self { Self(rawValue: "gameCenterAchievementsV2") }
            public static var gameCenterActivities: Self { Self(rawValue: "gameCenterActivities") }
            public static var gameCenterChallenges: Self { Self(rawValue: "gameCenterChallenges") }
            public static var defaultLeaderboard: Self { Self(rawValue: "defaultLeaderboard") }
            public static var defaultLeaderboardV2: Self { Self(rawValue: "defaultLeaderboardV2") }
            public static var defaultGroupLeaderboard: Self { Self(rawValue: "defaultGroupLeaderboard") }
            public static var defaultGroupLeaderboardV2: Self { Self(rawValue: "defaultGroupLeaderboardV2") }
            public static var achievementReleases: Self { Self(rawValue: "achievementReleases") }
            public static var activityReleases: Self { Self(rawValue: "activityReleases") }
            public static var challengeReleases: Self { Self(rawValue: "challengeReleases") }
            public static var leaderboardReleases: Self { Self(rawValue: "leaderboardReleases") }
            public static var leaderboardSetReleases: Self { Self(rawValue: "leaderboardSetReleases") }
            public static var blockedPlayers: Self { Self(rawValue: "blockedPlayers") }
            public static var challengesMinimumPlatformVersions: Self { Self(rawValue: "challengesMinimumPlatformVersions") }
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

        public struct FieldsGameCenterAppVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var enabled: Self { Self(rawValue: "enabled") }
            public static var compatibilityVersions: Self { Self(rawValue: "compatibilityVersions") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var gameCenterDetails: Self { Self(rawValue: "gameCenterDetails") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var gameCenterLeaderboardsV2: Self { Self(rawValue: "gameCenterLeaderboardsV2") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterLeaderboardSetsV2: Self { Self(rawValue: "gameCenterLeaderboardSetsV2") }
            public static var gameCenterAchievements: Self { Self(rawValue: "gameCenterAchievements") }
            public static var gameCenterAchievementsV2: Self { Self(rawValue: "gameCenterAchievementsV2") }
            public static var gameCenterActivities: Self { Self(rawValue: "gameCenterActivities") }
            public static var gameCenterChallenges: Self { Self(rawValue: "gameCenterChallenges") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboards: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var defaultFormatter: Self { Self(rawValue: "defaultFormatter") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var submissionType: Self { Self(rawValue: "submissionType") }
            public static var scoreSortType: Self { Self(rawValue: "scoreSortType") }
            public static var scoreRangeStart: Self { Self(rawValue: "scoreRangeStart") }
            public static var scoreRangeEnd: Self { Self(rawValue: "scoreRangeEnd") }
            public static var recurrenceStartDate: Self { Self(rawValue: "recurrenceStartDate") }
            public static var recurrenceDuration: Self { Self(rawValue: "recurrenceDuration") }
            public static var recurrenceRule: Self { Self(rawValue: "recurrenceRule") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var activityProperties: Self { Self(rawValue: "activityProperties") }
            public static var visibility: Self { Self(rawValue: "visibility") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var groupLeaderboard: Self { Self(rawValue: "groupLeaderboard") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var challenge: Self { Self(rawValue: "challenge") }
            public static var gameCenterScoreModerations: Self { Self(rawValue: "gameCenterScoreModerations") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var groupLeaderboardSet: Self { Self(rawValue: "groupLeaderboardSet") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterAchievements: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var points: Self { Self(rawValue: "points") }
            public static var showBeforeEarned: Self { Self(rawValue: "showBeforeEarned") }
            public static var repeatable: Self { Self(rawValue: "repeatable") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var activityProperties: Self { Self(rawValue: "activityProperties") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var groupAchievement: Self { Self(rawValue: "groupAchievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterActivities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var playStyle: Self { Self(rawValue: "playStyle") }
            public static var minimumPlayersCount: Self { Self(rawValue: "minimumPlayersCount") }
            public static var maximumPlayersCount: Self { Self(rawValue: "maximumPlayersCount") }
            public static var supportsPartyCode: Self { Self(rawValue: "supportsPartyCode") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var properties: Self { Self(rawValue: "properties") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var achievements: Self { Self(rawValue: "achievements") }
            public static var achievementsV2: Self { Self(rawValue: "achievementsV2") }
            public static var leaderboards: Self { Self(rawValue: "leaderboards") }
            public static var leaderboardsV2: Self { Self(rawValue: "leaderboardsV2") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterChallenges: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var challengeType: Self { Self(rawValue: "challengeType") }
            public static var repeatable: Self { Self(rawValue: "repeatable") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var leaderboard: Self { Self(rawValue: "leaderboard") }
            public static var leaderboardV2: Self { Self(rawValue: "leaderboardV2") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterAchievementReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var live: Self { Self(rawValue: "live") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterAchievement: Self { Self(rawValue: "gameCenterAchievement") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsGameCenterActivityVersionReleases: String, Hashable, Codable, Sendable {
            case version
        }

        public enum FieldsGameCenterChallengeVersionReleases: String, Hashable, Codable, Sendable {
            case version
        }

        public struct FieldsGameCenterLeaderboardReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var live: Self { Self(rawValue: "live") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSetReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var live: Self { Self(rawValue: "live") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterLeaderboardSet: Self { Self(rawValue: "gameCenterLeaderboardSet") }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var app: Self { Self(rawValue: "app") }
            public static var gameCenterAppVersions: Self { Self(rawValue: "gameCenterAppVersions") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var gameCenterLeaderboardsV2: Self { Self(rawValue: "gameCenterLeaderboardsV2") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterLeaderboardSetsV2: Self { Self(rawValue: "gameCenterLeaderboardSetsV2") }
            public static var gameCenterAchievements: Self { Self(rawValue: "gameCenterAchievements") }
            public static var gameCenterAchievementsV2: Self { Self(rawValue: "gameCenterAchievementsV2") }
            public static var gameCenterActivities: Self { Self(rawValue: "gameCenterActivities") }
            public static var gameCenterChallenges: Self { Self(rawValue: "gameCenterChallenges") }
            public static var defaultLeaderboard: Self { Self(rawValue: "defaultLeaderboard") }
            public static var defaultLeaderboardV2: Self { Self(rawValue: "defaultLeaderboardV2") }
            public static var defaultGroupLeaderboard: Self { Self(rawValue: "defaultGroupLeaderboard") }
            public static var defaultGroupLeaderboardV2: Self { Self(rawValue: "defaultGroupLeaderboardV2") }
            public static var achievementReleases: Self { Self(rawValue: "achievementReleases") }
            public static var activityReleases: Self { Self(rawValue: "activityReleases") }
            public static var challengeReleases: Self { Self(rawValue: "challengeReleases") }
            public static var leaderboardReleases: Self { Self(rawValue: "leaderboardReleases") }
            public static var leaderboardSetReleases: Self { Self(rawValue: "leaderboardSetReleases") }
            public static var challengesMinimumPlatformVersions: Self { Self(rawValue: "challengesMinimumPlatformVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'gameCenterAppVersions.enabled'
    public static var gameCenterAppVersionsEnabled: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[gameCenterAppVersions.enabled]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterDetails
    public static var gameCenterDetails: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterDetails]?> {
        .init(Relation(key: "fields[gameCenterDetails]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type apps
    public static var apps: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsApps]?> {
        .init(Relation(key: "fields[apps]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAppVersions
    public static var gameCenterAppVersions: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterAppVersions]?> {
        .init(Relation(key: "fields[gameCenterAppVersions]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterGroups
    public static var gameCenterGroups: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterGroups]?> {
        .init(Relation(key: "fields[gameCenterGroups]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboards
    public static var gameCenterLeaderboards: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterLeaderboards]?> {
        .init(Relation(key: "fields[gameCenterLeaderboards]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSets
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardSets]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievements
    public static var gameCenterAchievements: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterAchievements]?> {
        .init(Relation(key: "fields[gameCenterAchievements]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivities
    public static var gameCenterActivities: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterActivities]?> {
        .init(Relation(key: "fields[gameCenterActivities]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallenges
    public static var gameCenterChallenges: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterChallenges]?> {
        .init(Relation(key: "fields[gameCenterChallenges]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementReleases
    public static var gameCenterAchievementReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterAchievementReleases]?> {
        .init(Relation(key: "fields[gameCenterAchievementReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivityVersionReleases
    public static var gameCenterActivityVersionReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterActivityVersionReleases]?> {
        .init(Relation(key: "fields[gameCenterActivityVersionReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeVersionReleases
    public static var gameCenterChallengeVersionReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterChallengeVersionReleases]?> {
        .init(Relation(key: "fields[gameCenterChallengeVersionReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardReleases
    public static var gameCenterLeaderboardReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardReleases]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetReleases
    public static var gameCenterLeaderboardSetReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardSetReleases]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.Fields, [GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterAppVersions returned (when they are included)
    public static var gameCenterAppVersions: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterAppVersions]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboards returned (when they are included)
    public static var gameCenterLeaderboards: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboards]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboardsV2 returned (when they are included)
    public static var gameCenterLeaderboardsV2: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboardsV2]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboardSets returned (when they are included)
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboardSetsV2 returned (when they are included)
    public static var gameCenterLeaderboardSetsV2: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboardSetsV2]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterAchievements returned (when they are included)
    public static var gameCenterAchievements: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterAchievements]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterAchievementsV2 returned (when they are included)
    public static var gameCenterAchievementsV2: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterAchievementsV2]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterActivities returned (when they are included)
    public static var gameCenterActivities: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterActivities]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related gameCenterChallenges returned (when they are included)
    public static var gameCenterChallenges: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterChallenges]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related achievementReleases returned (when they are included)
    public static var achievementReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[achievementReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related activityReleases returned (when they are included)
    public static var activityReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[activityReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related challengeReleases returned (when they are included)
    public static var challengeReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[challengeReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related leaderboardReleases returned (when they are included)
    public static var leaderboardReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[leaderboardReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related leaderboardSetReleases returned (when they are included)
    public static var leaderboardSetReleases: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[leaderboardSetReleases]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related challengesMinimumPlatformVersions returned (when they are included)
    public static var challengesMinimumPlatformVersions: RelationKey<GameCenterGroupsGameCenterDetailsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[challengesMinimumPlatformVersions]"))
    }
}
