import Foundation

public struct Build: Hashable, Codable, Sendable {
    public var type: `Type` = .builds

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .builds,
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

extension Build {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: String?

        public var uploadedDate: String?

        public var expirationDate: String?

        public var expired: Bool?

        public var minOsVersion: String?

        public var lsMinimumSystemVersion: String?

        public var computedMinMacOsVersion: String?

        public var computedMinVisionOsVersion: String?

        public var iconAssetToken: ImageAsset?

        public var processingState: ProcessingState?

        public var buildAudienceType: BuildAudienceType?

        public var usesNonExemptEncryption: Bool?

        public init(
            version: String? = nil,
            uploadedDate: String? = nil,
            expirationDate: String? = nil,
            expired: Bool? = nil,
            minOsVersion: String? = nil,
            lsMinimumSystemVersion: String? = nil,
            computedMinMacOsVersion: String? = nil,
            computedMinVisionOsVersion: String? = nil,
            iconAssetToken: ImageAsset? = nil,
            processingState: ProcessingState? = nil,
            buildAudienceType: BuildAudienceType? = nil,
            usesNonExemptEncryption: Bool? = nil
        ) {
            self.version = version
            self.uploadedDate = uploadedDate
            self.expirationDate = expirationDate
            self.expired = expired
            self.minOsVersion = minOsVersion
            self.lsMinimumSystemVersion = lsMinimumSystemVersion
            self.computedMinMacOsVersion = computedMinMacOsVersion
            self.computedMinVisionOsVersion = computedMinVisionOsVersion
            self.iconAssetToken = iconAssetToken
            self.processingState = processingState
            self.buildAudienceType = buildAudienceType
            self.usesNonExemptEncryption = usesNonExemptEncryption
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case uploadedDate
            case expirationDate
            case expired
            case minOsVersion
            case lsMinimumSystemVersion
            case computedMinMacOsVersion
            case computedMinVisionOsVersion
            case iconAssetToken
            case processingState
            case buildAudienceType
            case usesNonExemptEncryption
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var preReleaseVersion: PreReleaseVersion?

        public var individualTesters: IndividualTesters?

        public var betaGroups: BetaGroups?

        public var betaBuildLocalizations: BetaBuildLocalizations?

        public var appEncryptionDeclaration: AppEncryptionDeclaration?

        public var betaAppReviewSubmission: BetaAppReviewSubmission?

        public var app: App?

        public var buildBetaDetail: BuildBetaDetail?

        public var appStoreVersion: AppStoreVersion?

        public var icons: Icons?

        public var buildBundles: BuildBundles?

        public var buildUpload: BuildUpload?

        public var perfPowerMetrics: PerfPowerMetrics?

        public var diagnosticSignatures: DiagnosticSignatures?

        public init(
            preReleaseVersion: PreReleaseVersion? = nil,
            individualTesters: IndividualTesters? = nil,
            betaGroups: BetaGroups? = nil,
            betaBuildLocalizations: BetaBuildLocalizations? = nil,
            appEncryptionDeclaration: AppEncryptionDeclaration? = nil,
            betaAppReviewSubmission: BetaAppReviewSubmission? = nil,
            app: App? = nil,
            buildBetaDetail: BuildBetaDetail? = nil,
            appStoreVersion: AppStoreVersion? = nil,
            icons: Icons? = nil,
            buildBundles: BuildBundles? = nil,
            buildUpload: BuildUpload? = nil,
            perfPowerMetrics: PerfPowerMetrics? = nil,
            diagnosticSignatures: DiagnosticSignatures? = nil
        ) {
            self.preReleaseVersion = preReleaseVersion
            self.individualTesters = individualTesters
            self.betaGroups = betaGroups
            self.betaBuildLocalizations = betaBuildLocalizations
            self.appEncryptionDeclaration = appEncryptionDeclaration
            self.betaAppReviewSubmission = betaAppReviewSubmission
            self.app = app
            self.buildBetaDetail = buildBetaDetail
            self.appStoreVersion = appStoreVersion
            self.icons = icons
            self.buildBundles = buildBundles
            self.buildUpload = buildUpload
            self.perfPowerMetrics = perfPowerMetrics
            self.diagnosticSignatures = diagnosticSignatures
        }

        private enum CodingKeys: String, CodingKey {
            case preReleaseVersion
            case individualTesters
            case betaGroups
            case betaBuildLocalizations
            case appEncryptionDeclaration
            case betaAppReviewSubmission
            case app
            case buildBetaDetail
            case appStoreVersion
            case icons
            case buildBundles
            case buildUpload
            case perfPowerMetrics
            case diagnosticSignatures
        }
    }
}

extension Build.Attributes {
    public struct ProcessingState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
}

extension Build.Relationships {
    public struct PreReleaseVersion: Hashable, Codable, Sendable {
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

    public struct IndividualTesters: Hashable, Codable, Sendable {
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

    public struct BetaGroups: Hashable, Codable, Sendable {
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

    public struct BetaBuildLocalizations: Hashable, Codable, Sendable {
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

    public struct AppEncryptionDeclaration: Hashable, Codable, Sendable {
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

    public struct BetaAppReviewSubmission: Hashable, Codable, Sendable {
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

    public struct App: Hashable, Codable, Sendable {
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

    public struct BuildBetaDetail: Hashable, Codable, Sendable {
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

    public struct AppStoreVersion: Hashable, Codable, Sendable {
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

    public struct Icons: Hashable, Codable, Sendable {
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

    public struct BuildBundles: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }

    public struct BuildUpload: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PerfPowerMetrics: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct DiagnosticSignatures: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension Build.Relationships.PreReleaseVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .preReleaseVersions

        public var id: String

        public init(
            type: `Type` = .preReleaseVersions,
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

extension Build.Relationships.PreReleaseVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case preReleaseVersions
    }
}

extension Build.Relationships.IndividualTesters {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaTesters

        public var id: String

        public init(
            type: `Type` = .betaTesters,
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

extension Build.Relationships.IndividualTesters.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }
}

extension Build.Relationships.BetaGroups {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var id: String

        public init(
            type: `Type` = .betaGroups,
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

extension Build.Relationships.BetaGroups.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }
}

extension Build.Relationships.BetaBuildLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaBuildLocalizations

        public var id: String

        public init(
            type: `Type` = .betaBuildLocalizations,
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

extension Build.Relationships.BetaBuildLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaBuildLocalizations
    }
}

extension Build.Relationships.AppEncryptionDeclaration {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarations

        public var id: String

        public init(
            type: `Type` = .appEncryptionDeclarations,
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

extension Build.Relationships.AppEncryptionDeclaration.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }
}

extension Build.Relationships.BetaAppReviewSubmission {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppReviewSubmissions

        public var id: String

        public init(
            type: `Type` = .betaAppReviewSubmissions,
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

extension Build.Relationships.BetaAppReviewSubmission.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppReviewSubmissions
    }
}

extension Build.Relationships.App {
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

extension Build.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension Build.Relationships.BuildBetaDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildBetaDetails

        public var id: String

        public init(
            type: `Type` = .buildBetaDetails,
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

extension Build.Relationships.BuildBetaDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBetaDetails
    }
}

extension Build.Relationships.AppStoreVersion {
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

extension Build.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension Build.Relationships.Icons {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildIcons

        public var id: String

        public init(
            type: `Type` = .buildIcons,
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

extension Build.Relationships.Icons.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildIcons
    }
}

extension Build.Relationships.BuildBundles {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildBundles

        public var id: String

        public init(
            type: `Type` = .buildBundles,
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

extension Build.Relationships.BuildBundles.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBundles
    }
}

extension Build.Relationships.BuildUpload {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploads

        public var id: String

        public init(
            type: `Type` = .buildUploads,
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

extension Build.Relationships.BuildUpload.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploads
    }
}
