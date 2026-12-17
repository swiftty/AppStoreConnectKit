import Foundation

public struct ReviewSubmissionItemCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension ReviewSubmissionItemCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .reviewSubmissionItems

        public var relationships: Relationships

        public init(
            type: `Type` = .reviewSubmissionItems,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissionItems
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var reviewSubmission: ReviewSubmission

        public var appStoreVersion: AppStoreVersion?

        public var appCustomProductPageVersion: AppCustomProductPageVersion?

        public var appStoreVersionExperiment: AppStoreVersionExperiment?

        public var appStoreVersionExperimentV2: AppStoreVersionExperimentV2?

        public var appEvent: AppEvent?

        public var appAssetLibraryImage: AppAssetLibraryImage?

        public var appAssetLibraryVideo: AppAssetLibraryVideo?

        public var backgroundAssetVersion: BackgroundAssetVersion?

        public var gameCenterAchievementVersion: GameCenterAchievementVersion?

        public var gameCenterActivityVersion: GameCenterActivityVersion?

        public var gameCenterChallengeVersion: GameCenterChallengeVersion?

        public var gameCenterLeaderboardSetVersion: GameCenterLeaderboardSetVersion?

        public var gameCenterLeaderboardVersion: GameCenterLeaderboardVersion?

        public var inAppPurchaseVersion: InAppPurchaseVersion?

        public var subscriptionVersion: SubscriptionVersion?

        public var subscriptionGroupVersion: SubscriptionGroupVersion?

        public var retentionMessageVersion: RetentionMessageVersion?

        public init(
            reviewSubmission: ReviewSubmission,
            appStoreVersion: AppStoreVersion? = nil,
            appCustomProductPageVersion: AppCustomProductPageVersion? = nil,
            appStoreVersionExperiment: AppStoreVersionExperiment? = nil,
            appStoreVersionExperimentV2: AppStoreVersionExperimentV2? = nil,
            appEvent: AppEvent? = nil,
            appAssetLibraryImage: AppAssetLibraryImage? = nil,
            appAssetLibraryVideo: AppAssetLibraryVideo? = nil,
            backgroundAssetVersion: BackgroundAssetVersion? = nil,
            gameCenterAchievementVersion: GameCenterAchievementVersion? = nil,
            gameCenterActivityVersion: GameCenterActivityVersion? = nil,
            gameCenterChallengeVersion: GameCenterChallengeVersion? = nil,
            gameCenterLeaderboardSetVersion: GameCenterLeaderboardSetVersion? = nil,
            gameCenterLeaderboardVersion: GameCenterLeaderboardVersion? = nil,
            inAppPurchaseVersion: InAppPurchaseVersion? = nil,
            subscriptionVersion: SubscriptionVersion? = nil,
            subscriptionGroupVersion: SubscriptionGroupVersion? = nil,
            retentionMessageVersion: RetentionMessageVersion? = nil
        ) {
            self.reviewSubmission = reviewSubmission
            self.appStoreVersion = appStoreVersion
            self.appCustomProductPageVersion = appCustomProductPageVersion
            self.appStoreVersionExperiment = appStoreVersionExperiment
            self.appStoreVersionExperimentV2 = appStoreVersionExperimentV2
            self.appEvent = appEvent
            self.appAssetLibraryImage = appAssetLibraryImage
            self.appAssetLibraryVideo = appAssetLibraryVideo
            self.backgroundAssetVersion = backgroundAssetVersion
            self.gameCenterAchievementVersion = gameCenterAchievementVersion
            self.gameCenterActivityVersion = gameCenterActivityVersion
            self.gameCenterChallengeVersion = gameCenterChallengeVersion
            self.gameCenterLeaderboardSetVersion = gameCenterLeaderboardSetVersion
            self.gameCenterLeaderboardVersion = gameCenterLeaderboardVersion
            self.inAppPurchaseVersion = inAppPurchaseVersion
            self.subscriptionVersion = subscriptionVersion
            self.subscriptionGroupVersion = subscriptionGroupVersion
            self.retentionMessageVersion = retentionMessageVersion
        }

        private enum CodingKeys: String, CodingKey {
            case reviewSubmission
            case appStoreVersion
            case appCustomProductPageVersion
            case appStoreVersionExperiment
            case appStoreVersionExperimentV2
            case appEvent
            case appAssetLibraryImage
            case appAssetLibraryVideo
            case backgroundAssetVersion
            case gameCenterAchievementVersion
            case gameCenterActivityVersion
            case gameCenterChallengeVersion
            case gameCenterLeaderboardSetVersion
            case gameCenterLeaderboardVersion
            case inAppPurchaseVersion
            case subscriptionVersion
            case subscriptionGroupVersion
            case retentionMessageVersion
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships {
    public struct ReviewSubmission: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperiment: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperimentV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppEvent: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppAssetLibraryImage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppAssetLibraryVideo: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BackgroundAssetVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterAchievementVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterActivityVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterChallengeVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboardSetVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboardVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct InAppPurchaseVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SubscriptionVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SubscriptionGroupVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct RetentionMessageVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.ReviewSubmission {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .reviewSubmissions

        public var id: String

        public init(
            type: `Type` = .reviewSubmissions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.ReviewSubmission.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppStoreVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppCustomProductPageVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageVersions

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppCustomProductPageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppStoreVersionExperiment {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperiments,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppStoreVersionExperiment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppStoreVersionExperimentV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperiments,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppStoreVersionExperimentV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppEvent {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEvents

        public var id: String

        public init(
            type: `Type` = .appEvents,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppEvent.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppAssetLibraryImage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryImages

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryImages,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppAssetLibraryImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppAssetLibraryVideo {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryVideos

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryVideos,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.AppAssetLibraryVideo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.BackgroundAssetVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetVersions

        public var id: String

        public init(
            type: `Type` = .backgroundAssetVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.BackgroundAssetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterAchievementVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterAchievementVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterActivityVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterActivityVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterActivityVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterChallengeVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterChallengeVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterChallengeVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterLeaderboardSetVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSetVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterLeaderboardSetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterLeaderboardVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.GameCenterLeaderboardVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.InAppPurchaseVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseVersions

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.InAppPurchaseVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.SubscriptionVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionVersions

        public var id: String

        public init(
            type: `Type` = .subscriptionVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.SubscriptionVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.SubscriptionGroupVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupVersions

        public var id: String

        public init(
            type: `Type` = .subscriptionGroupVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.SubscriptionGroupVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.RetentionMessageVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageVersions

        public var id: String

        public init(
            type: `Type` = .retentionMessageVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension ReviewSubmissionItemCreateRequest.DataValue.Relationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}
