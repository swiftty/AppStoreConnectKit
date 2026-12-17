import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionExternalBetaRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .backgroundAssetVersionExternalBetaReleases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .backgroundAssetVersionExternalBetaReleases,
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

extension BackgroundAssetVersionExternalBetaRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersionExternalBetaReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var state: BackgroundAssetVersionExternalBetaReleaseState?

        public init(state: BackgroundAssetVersionExternalBetaReleaseState? = nil) {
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

extension BackgroundAssetVersionExternalBetaRelease.Relationships {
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

extension BackgroundAssetVersionExternalBetaRelease.Relationships.BackgroundAssetVersion {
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

extension BackgroundAssetVersionExternalBetaRelease.Relationships.BackgroundAssetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}
