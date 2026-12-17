import Foundation
import AppStoreConnectKit_Core

public struct CiMacOsVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .ciMacOsVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciMacOsVersions,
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

extension CiMacOsVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciMacOsVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: String?

        public var name: String?

        public init(
            version: String? = nil,
            name: String? = nil
        ) {
            self.version = version
            self.name = name
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case name
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var xcodeVersions: XcodeVersions?

        public init(xcodeVersions: XcodeVersions? = nil) {
            self.xcodeVersions = xcodeVersions
        }

        private enum CodingKeys: String, CodingKey {
            case xcodeVersions
        }
    }
}

extension CiMacOsVersion.Relationships {
    public struct XcodeVersions: Hashable, Codable, Sendable {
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
}

extension CiMacOsVersion.Relationships.XcodeVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciXcodeVersions

        public var id: String

        public init(
            type: `Type` = .ciXcodeVersions,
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

extension CiMacOsVersion.Relationships.XcodeVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciXcodeVersions
    }
}
