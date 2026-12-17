import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAsset: Hashable, Codable, Sendable {
    public var type: `Type` = .backgroundAssets

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .backgroundAssets,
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

extension BackgroundAsset {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var archived: Bool?

        public var assetPackIdentifier: String?

        public var createdDate: String?

        public var usedBytes: Int?

        public init(
            archived: Bool? = nil,
            assetPackIdentifier: String? = nil,
            createdDate: String? = nil,
            usedBytes: Int? = nil
        ) {
            self.archived = archived
            self.assetPackIdentifier = assetPackIdentifier
            self.createdDate = createdDate
            self.usedBytes = usedBytes
        }

        private enum CodingKeys: String, CodingKey {
            case archived
            case assetPackIdentifier
            case createdDate
            case usedBytes
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var versions: Versions?

        public var appStoreVersion: AppStoreVersion?

        public var internalBetaVersion: InternalBetaVersion?

        public var externalBetaVersion: ExternalBetaVersion?

        public init(
            app: App? = nil,
            versions: Versions? = nil,
            appStoreVersion: AppStoreVersion? = nil,
            internalBetaVersion: InternalBetaVersion? = nil,
            externalBetaVersion: ExternalBetaVersion? = nil
        ) {
            self.app = app
            self.versions = versions
            self.appStoreVersion = appStoreVersion
            self.internalBetaVersion = internalBetaVersion
            self.externalBetaVersion = externalBetaVersion
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case versions
            case appStoreVersion
            case internalBetaVersion
            case externalBetaVersion
        }
    }
}

extension BackgroundAsset.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Versions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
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

    public struct InternalBetaVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ExternalBetaVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BackgroundAsset.Relationships.App {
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

extension BackgroundAsset.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension BackgroundAsset.Relationships.AppStoreVersion {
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

extension BackgroundAsset.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}

extension BackgroundAsset.Relationships.InternalBetaVersion {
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

extension BackgroundAsset.Relationships.InternalBetaVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}

extension BackgroundAsset.Relationships.ExternalBetaVersion {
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

extension BackgroundAsset.Relationships.ExternalBetaVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}
