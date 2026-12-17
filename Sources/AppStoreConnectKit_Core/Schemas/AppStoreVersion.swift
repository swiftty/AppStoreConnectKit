import Foundation

public struct AppStoreVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersions,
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

extension AppStoreVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var platform: Platform?

        public var versionString: String?

        @available(*, deprecated)
        public var appStoreState: AppStoreVersionState?

        public var appVersionState: AppVersionState?

        public var copyright: String?

        public var reviewType: ReviewType?

        public var releaseType: ReleaseType?

        public var earliestReleaseDate: String?

        @available(*, deprecated)
        public var usesIdfa: Bool?

        public var downloadable: Bool?

        public var createdDate: String?

        public init(
            platform: Platform? = nil,
            versionString: String? = nil,
            appStoreState: AppStoreVersionState? = nil,
            appVersionState: AppVersionState? = nil,
            copyright: String? = nil,
            reviewType: ReviewType? = nil,
            releaseType: ReleaseType? = nil,
            earliestReleaseDate: String? = nil,
            usesIdfa: Bool? = nil,
            downloadable: Bool? = nil,
            createdDate: String? = nil
        ) {
            self.platform = platform
            self.versionString = versionString
            self.appStoreState = appStoreState
            self.appVersionState = appVersionState
            self.copyright = copyright
            self.reviewType = reviewType
            self.releaseType = releaseType
            self.earliestReleaseDate = earliestReleaseDate
            self.usesIdfa = usesIdfa
            self.downloadable = downloadable
            self.createdDate = createdDate
        }

        private enum CodingKeys: String, CodingKey {
            case platform
            case versionString
            case appStoreState
            case appVersionState
            case copyright
            case reviewType
            case releaseType
            case earliestReleaseDate
            case usesIdfa
            case downloadable
            case createdDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var appStoreVersionLocalizations: AppStoreVersionLocalizations?

        public var build: Build?

        public var appStoreVersionPhasedRelease: AppStoreVersionPhasedRelease?

        public var gameCenterAppVersion: GameCenterAppVersion?

        public var routingAppCoverage: RoutingAppCoverage?

        public var appStoreReviewDetail: AppStoreReviewDetail?

        public var appStoreVersionSubmission: AppStoreVersionSubmission?

        public var appClipDefaultExperience: AppClipDefaultExperience?

        public var appStoreVersionExperiments: AppStoreVersionExperiments?

        public var appStoreVersionExperimentsV2: AppStoreVersionExperimentsV2?

        public var customerReviews: CustomerReviews?

        public var alternativeDistributionPackage: AlternativeDistributionPackage?

        public init(
            app: App? = nil,
            appStoreVersionLocalizations: AppStoreVersionLocalizations? = nil,
            build: Build? = nil,
            appStoreVersionPhasedRelease: AppStoreVersionPhasedRelease? = nil,
            gameCenterAppVersion: GameCenterAppVersion? = nil,
            routingAppCoverage: RoutingAppCoverage? = nil,
            appStoreReviewDetail: AppStoreReviewDetail? = nil,
            appStoreVersionSubmission: AppStoreVersionSubmission? = nil,
            appClipDefaultExperience: AppClipDefaultExperience? = nil,
            appStoreVersionExperiments: AppStoreVersionExperiments? = nil,
            appStoreVersionExperimentsV2: AppStoreVersionExperimentsV2? = nil,
            customerReviews: CustomerReviews? = nil,
            alternativeDistributionPackage: AlternativeDistributionPackage? = nil
        ) {
            self.app = app
            self.appStoreVersionLocalizations = appStoreVersionLocalizations
            self.build = build
            self.appStoreVersionPhasedRelease = appStoreVersionPhasedRelease
            self.gameCenterAppVersion = gameCenterAppVersion
            self.routingAppCoverage = routingAppCoverage
            self.appStoreReviewDetail = appStoreReviewDetail
            self.appStoreVersionSubmission = appStoreVersionSubmission
            self.appClipDefaultExperience = appClipDefaultExperience
            self.appStoreVersionExperiments = appStoreVersionExperiments
            self.appStoreVersionExperimentsV2 = appStoreVersionExperimentsV2
            self.customerReviews = customerReviews
            self.alternativeDistributionPackage = alternativeDistributionPackage
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case appStoreVersionLocalizations
            case build
            case appStoreVersionPhasedRelease
            case gameCenterAppVersion
            case routingAppCoverage
            case appStoreReviewDetail
            case appStoreVersionSubmission
            case appClipDefaultExperience
            case appStoreVersionExperiments
            case appStoreVersionExperimentsV2
            case customerReviews
            case alternativeDistributionPackage
        }
    }
}

extension AppStoreVersion.Attributes {
    public struct ReviewType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appStore: Self { Self(rawValue: "APP_STORE") }
        public static var notarization: Self { Self(rawValue: "NOTARIZATION") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ReleaseType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var manual: Self { Self(rawValue: "MANUAL") }
        public static var afterApproval: Self { Self(rawValue: "AFTER_APPROVAL") }
        public static var scheduled: Self { Self(rawValue: "SCHEDULED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppStoreVersion.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionLocalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct Build: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppStoreVersionPhasedRelease: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct GameCenterAppVersion: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct RoutingAppCoverage: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppStoreReviewDetail: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppStoreVersionSubmission: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppClipDefaultExperience: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppStoreVersionExperiments: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppStoreVersionExperimentsV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct CustomerReviews: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct AlternativeDistributionPackage: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension AppStoreVersion.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppStoreVersion.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppStoreVersion.Relationships.AppStoreVersionLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionLocalizations

        public var id: String

        public init(
            type: `Type` = .appStoreVersionLocalizations,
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

extension AppStoreVersion.Relationships.AppStoreVersionLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppStoreVersion.Relationships.Build {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension AppStoreVersion.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension AppStoreVersion.Relationships.AppStoreVersionPhasedRelease {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionPhasedReleases

        public var id: String

        public init(
            type: `Type` = .appStoreVersionPhasedReleases,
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

extension AppStoreVersion.Relationships.AppStoreVersionPhasedRelease.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionPhasedReleases
    }
}

extension AppStoreVersion.Relationships.GameCenterAppVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAppVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterAppVersions,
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

extension AppStoreVersion.Relationships.GameCenterAppVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAppVersions
    }
}

extension AppStoreVersion.Relationships.RoutingAppCoverage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .routingAppCoverages

        public var id: String

        public init(
            type: `Type` = .routingAppCoverages,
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

extension AppStoreVersion.Relationships.RoutingAppCoverage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case routingAppCoverages
    }
}

extension AppStoreVersion.Relationships.AppStoreReviewDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreReviewDetails

        public var id: String

        public init(
            type: `Type` = .appStoreReviewDetails,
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

extension AppStoreVersion.Relationships.AppStoreReviewDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreReviewDetails
    }
}

extension AppStoreVersion.Relationships.AppStoreVersionSubmission {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionSubmissions

        public var id: String

        public init(
            type: `Type` = .appStoreVersionSubmissions,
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

extension AppStoreVersion.Relationships.AppStoreVersionSubmission.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionSubmissions
    }
}

extension AppStoreVersion.Relationships.AppClipDefaultExperience {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperiences

        public var id: String

        public init(
            type: `Type` = .appClipDefaultExperiences,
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

extension AppStoreVersion.Relationships.AppClipDefaultExperience.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}

extension AppStoreVersion.Relationships.AppStoreVersionExperiments {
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

extension AppStoreVersion.Relationships.AppStoreVersionExperiments.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension AppStoreVersion.Relationships.AppStoreVersionExperimentsV2 {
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

extension AppStoreVersion.Relationships.AppStoreVersionExperimentsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension AppStoreVersion.Relationships.AlternativeDistributionPackage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionPackages

        public var id: String

        public init(
            type: `Type` = .alternativeDistributionPackages,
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

extension AppStoreVersion.Relationships.AlternativeDistributionPackage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackages
    }
}
