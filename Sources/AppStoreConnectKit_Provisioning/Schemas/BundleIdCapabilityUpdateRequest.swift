import Foundation

public struct BundleIdCapabilityUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BundleIdCapabilityUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIdCapabilities

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .bundleIdCapabilities,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension BundleIdCapabilityUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIdCapabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var capabilityType: CapabilityType?

        public var settings: [CapabilitySetting]?

        public init(
            capabilityType: CapabilityType? = nil,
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
}
