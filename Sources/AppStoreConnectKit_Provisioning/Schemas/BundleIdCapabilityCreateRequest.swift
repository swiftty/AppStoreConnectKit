import Foundation

public struct BundleIdCapabilityCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BundleIdCapabilityCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIdCapabilities

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .bundleIdCapabilities,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension BundleIdCapabilityCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIdCapabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var capabilityType: CapabilityType

        public var settings: [CapabilitySetting]?

        public init(
            capabilityType: CapabilityType,
            settings: [CapabilitySetting]? = nil
        ) {
            self.capabilityType = capabilityType
            self.settings = settings
        }

        private enum CodingKeys: String, CodingKey {
            case capabilityType
            case settings
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var bundleId: BundleId

        public init(bundleId: BundleId) {
            self.bundleId = bundleId
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
        }
    }
}

extension BundleIdCapabilityCreateRequest.DataValue.Relationships {
    public struct BundleId: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BundleIdCapabilityCreateRequest.DataValue.Relationships.BundleId {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIds

        public var id: String

        public init(
            type: `Type` = .bundleIds,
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

extension BundleIdCapabilityCreateRequest.DataValue.Relationships.BundleId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }
}
