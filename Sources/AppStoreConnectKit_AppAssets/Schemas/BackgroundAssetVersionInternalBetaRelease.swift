import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionInternalBetaRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .backgroundAssetVersionInternalBetaReleases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .backgroundAssetVersionInternalBetaReleases,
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

extension BackgroundAssetVersionInternalBetaRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersionInternalBetaReleases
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
        public var backgroundAssetVersion: BackgroundAssetVersion?

        public init(backgroundAssetVersion: BackgroundAssetVersion? = nil) {
            self.backgroundAssetVersion = backgroundAssetVersion
        }

        private enum CodingKeys: String, CodingKey {
            case backgroundAssetVersion
        }
    }
}

extension BackgroundAssetVersionInternalBetaRelease.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var readyForTesting: Self { Self(rawValue: "READY_FOR_TESTING") }
        public static var superseded: Self { Self(rawValue: "SUPERSEDED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension BackgroundAssetVersionInternalBetaRelease.Relationships {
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

extension BackgroundAssetVersionInternalBetaRelease.Relationships.BackgroundAssetVersion {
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

extension BackgroundAssetVersionInternalBetaRelease.Relationships.BackgroundAssetVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetVersions
    }
}
