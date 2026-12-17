import Foundation
import AppStoreConnectKit_Core

public struct CiXcodeVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .ciXcodeVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciXcodeVersions,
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

extension CiXcodeVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciXcodeVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: String?

        public var name: String?

        public var testDestinations: [TestDestinations]?

        public init(
            version: String? = nil,
            name: String? = nil,
            testDestinations: [TestDestinations]? = nil
        ) {
            self.version = version
            self.name = name
            self.testDestinations = testDestinations
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case name
            case testDestinations
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var macOsVersions: MacOsVersions?

        public init(macOsVersions: MacOsVersions? = nil) {
            self.macOsVersions = macOsVersions
        }

        private enum CodingKeys: String, CodingKey {
            case macOsVersions
        }
    }
}

extension CiXcodeVersion.Attributes {
    public struct TestDestinations: Hashable, Codable, Sendable {
        public var deviceTypeName: String?

        public var deviceTypeIdentifier: String?

        public var availableRuntimes: [AvailableRuntimes]?

        public var kind: CiTestDestinationKind?

        public init(
            deviceTypeName: String? = nil,
            deviceTypeIdentifier: String? = nil,
            availableRuntimes: [AvailableRuntimes]? = nil,
            kind: CiTestDestinationKind? = nil
        ) {
            self.deviceTypeName = deviceTypeName
            self.deviceTypeIdentifier = deviceTypeIdentifier
            self.availableRuntimes = availableRuntimes
            self.kind = kind
        }

        private enum CodingKeys: String, CodingKey {
            case deviceTypeName
            case deviceTypeIdentifier
            case availableRuntimes
            case kind
        }
    }
}

extension CiXcodeVersion.Attributes.TestDestinations {
    public struct AvailableRuntimes: Hashable, Codable, Sendable {
        public var runtimeName: String?

        public var runtimeIdentifier: String?

        public init(
            runtimeName: String? = nil,
            runtimeIdentifier: String? = nil
        ) {
            self.runtimeName = runtimeName
            self.runtimeIdentifier = runtimeIdentifier
        }

        private enum CodingKeys: String, CodingKey {
            case runtimeName
            case runtimeIdentifier
        }
    }
}

extension CiXcodeVersion.Relationships {
    public struct MacOsVersions: Hashable, Codable, Sendable {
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

extension CiXcodeVersion.Relationships.MacOsVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciMacOsVersions

        public var id: String

        public init(
            type: `Type` = .ciMacOsVersions,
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

extension CiXcodeVersion.Relationships.MacOsVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciMacOsVersions
    }
}
