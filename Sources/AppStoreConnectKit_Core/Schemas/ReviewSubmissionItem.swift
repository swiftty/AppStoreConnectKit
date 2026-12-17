import Foundation

public struct ReviewSubmissionItem: Hashable, Codable, Sendable {
    public var type: `Type` = .reviewSubmissionItems

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .reviewSubmissionItems,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension ReviewSubmissionItem {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissionItems
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var state: State?

        public init(state: State? = nil) {
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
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

extension ReviewSubmissionItem.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var removed: Self { Self(rawValue: "REMOVED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension ReviewSubmissionItem.Relationships {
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

extension ReviewSubmissionItem.Relationships.AppStoreVersion {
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

extension ReviewSubmissionItem.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension ReviewSubmissionItem.Relationships.AppCustomProductPageVersion {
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

extension ReviewSubmissionItem.Relationships.AppCustomProductPageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}

extension ReviewSubmissionItem.Relationships.AppStoreVersionExperiment {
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

extension ReviewSubmissionItem.Relationships.AppStoreVersionExperiment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension ReviewSubmissionItem.Relationships.AppStoreVersionExperimentV2 {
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

extension ReviewSubmissionItem.Relationships.AppStoreVersionExperimentV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension ReviewSubmissionItem.Relationships.AppEvent {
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

extension ReviewSubmissionItem.Relationships.AppEvent.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension ReviewSubmissionItem.Relationships.AppAssetLibraryImage {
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

extension ReviewSubmissionItem.Relationships.AppAssetLibraryImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }
}

extension ReviewSubmissionItem.Relationships.AppAssetLibraryVideo {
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

extension ReviewSubmissionItem.Relationships.AppAssetLibraryVideo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }
}

extension ReviewSubmissionItem.Relationships.BackgroundAssetVersion {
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

extension ReviewSubmissionItem.Relationships.BackgroundAssetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}

extension ReviewSubmissionItem.Relationships.GameCenterAchievementVersion {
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

extension ReviewSubmissionItem.Relationships.GameCenterAchievementVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }
}

extension ReviewSubmissionItem.Relationships.GameCenterActivityVersion {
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

extension ReviewSubmissionItem.Relationships.GameCenterActivityVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }
}

extension ReviewSubmissionItem.Relationships.GameCenterChallengeVersion {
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

extension ReviewSubmissionItem.Relationships.GameCenterChallengeVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }
}

extension ReviewSubmissionItem.Relationships.GameCenterLeaderboardSetVersion {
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

extension ReviewSubmissionItem.Relationships.GameCenterLeaderboardSetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetVersions
    }
}

extension ReviewSubmissionItem.Relationships.GameCenterLeaderboardVersion {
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

extension ReviewSubmissionItem.Relationships.GameCenterLeaderboardVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }
}

extension ReviewSubmissionItem.Relationships.InAppPurchaseVersion {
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

extension ReviewSubmissionItem.Relationships.InAppPurchaseVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseVersions
    }
}

extension ReviewSubmissionItem.Relationships.SubscriptionVersion {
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

extension ReviewSubmissionItem.Relationships.SubscriptionVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionVersions
    }
}

extension ReviewSubmissionItem.Relationships.SubscriptionGroupVersion {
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

extension ReviewSubmissionItem.Relationships.SubscriptionGroupVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }
}

extension ReviewSubmissionItem.Relationships.RetentionMessageVersion {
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

extension ReviewSubmissionItem.Relationships.RetentionMessageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }
}
