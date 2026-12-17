import Foundation

public struct BackgroundAssetVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .backgroundAssetVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .backgroundAssetVersions,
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

extension BackgroundAssetVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var createdDate: String?

        public var platforms: [Platform]?

        public var state: BackgroundAssetVersionState?

        public var stateDetails: StateDetails?

        public var version: String?

        public var locale: String?

        public init(
            createdDate: String? = nil,
            platforms: [Platform]? = nil,
            state: BackgroundAssetVersionState? = nil,
            stateDetails: StateDetails? = nil,
            version: String? = nil,
            locale: String? = nil
        ) {
            self.createdDate = createdDate
            self.platforms = platforms
            self.state = state
            self.stateDetails = stateDetails
            self.version = version
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case createdDate
            case platforms
            case state
            case stateDetails
            case version
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var backgroundAsset: BackgroundAsset?

        public var internalBetaRelease: InternalBetaRelease?

        public var externalBetaRelease: ExternalBetaRelease?

        public var appStoreRelease: AppStoreRelease?

        public var assetFile: AssetFile?

        public var manifestFile: ManifestFile?

        public var backgroundAssetUploadFiles: BackgroundAssetUploadFiles?

        public init(
            backgroundAsset: BackgroundAsset? = nil,
            internalBetaRelease: InternalBetaRelease? = nil,
            externalBetaRelease: ExternalBetaRelease? = nil,
            appStoreRelease: AppStoreRelease? = nil,
            assetFile: AssetFile? = nil,
            manifestFile: ManifestFile? = nil,
            backgroundAssetUploadFiles: BackgroundAssetUploadFiles? = nil
        ) {
            self.backgroundAsset = backgroundAsset
            self.internalBetaRelease = internalBetaRelease
            self.externalBetaRelease = externalBetaRelease
            self.appStoreRelease = appStoreRelease
            self.assetFile = assetFile
            self.manifestFile = manifestFile
            self.backgroundAssetUploadFiles = backgroundAssetUploadFiles
        }

        private enum CodingKeys: String, CodingKey {
            case backgroundAsset
            case internalBetaRelease
            case externalBetaRelease
            case appStoreRelease
            case assetFile
            case manifestFile
            case backgroundAssetUploadFiles
        }
    }
}

extension BackgroundAssetVersion.Attributes {
    public struct StateDetails: Hashable, Codable, Sendable {
        public var errors: [StateDetail]?

        public var warnings: [StateDetail]?

        public var infos: [StateDetail]?

        public init(
            errors: [StateDetail]? = nil,
            warnings: [StateDetail]? = nil,
            infos: [StateDetail]? = nil
        ) {
            self.errors = errors
            self.warnings = warnings
            self.infos = infos
        }

        private enum CodingKeys: String, CodingKey {
            case errors
            case warnings
            case infos
        }
    }
}

extension BackgroundAssetVersion.Relationships {
    public struct BackgroundAsset: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct InternalBetaRelease: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ExternalBetaRelease: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreRelease: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AssetFile: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ManifestFile: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BackgroundAssetUploadFiles: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension BackgroundAssetVersion.Relationships.BackgroundAsset {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssets

        public var id: String

        public init(
            type: `Type` = .backgroundAssets,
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

extension BackgroundAssetVersion.Relationships.BackgroundAsset.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssets
    }
}

extension BackgroundAssetVersion.Relationships.InternalBetaRelease {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetVersionInternalBetaReleases

        public var id: String

        public init(
            type: `Type` = .backgroundAssetVersionInternalBetaReleases,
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

extension BackgroundAssetVersion.Relationships.InternalBetaRelease.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersionInternalBetaReleases
    }
}

extension BackgroundAssetVersion.Relationships.ExternalBetaRelease {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetVersionExternalBetaReleases

        public var id: String

        public init(
            type: `Type` = .backgroundAssetVersionExternalBetaReleases,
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

extension BackgroundAssetVersion.Relationships.ExternalBetaRelease.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersionExternalBetaReleases
    }
}

extension BackgroundAssetVersion.Relationships.AppStoreRelease {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetVersionAppStoreReleases

        public var id: String

        public init(
            type: `Type` = .backgroundAssetVersionAppStoreReleases,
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

extension BackgroundAssetVersion.Relationships.AppStoreRelease.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersionAppStoreReleases
    }
}

extension BackgroundAssetVersion.Relationships.AssetFile {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetUploadFiles

        public var id: String

        public init(
            type: `Type` = .backgroundAssetUploadFiles,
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

extension BackgroundAssetVersion.Relationships.AssetFile.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetUploadFiles
    }
}

extension BackgroundAssetVersion.Relationships.ManifestFile {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetUploadFiles

        public var id: String

        public init(
            type: `Type` = .backgroundAssetUploadFiles,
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

extension BackgroundAssetVersion.Relationships.ManifestFile.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetUploadFiles
    }
}
