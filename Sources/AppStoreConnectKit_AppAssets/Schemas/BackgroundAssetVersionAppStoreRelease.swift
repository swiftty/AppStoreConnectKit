import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionAppStoreRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .backgroundAssetVersionAppStoreReleases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .backgroundAssetVersionAppStoreReleases,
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

extension BackgroundAssetVersionAppStoreRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersionAppStoreReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var state: BackgroundAssetVersionAppStoreReleaseState?

        public init(state: BackgroundAssetVersionAppStoreReleaseState? = nil) {
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var backgroundAssetVersion: BackgroundAssetVersion?

        public init(backgroundAssetVersion: BackgroundAssetVersion? = nil) {
            self.backgroundAssetVersion = backgroundAssetVersion
        }

        private enum CodingKeys: String, CodingKey {
            case backgroundAssetVersion
        }
    }
}

extension BackgroundAssetVersionAppStoreRelease.Relationships {
    public struct BackgroundAssetVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BackgroundAssetVersionAppStoreRelease.Relationships.BackgroundAssetVersion {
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

extension BackgroundAssetVersionAppStoreRelease.Relationships.BackgroundAssetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}
