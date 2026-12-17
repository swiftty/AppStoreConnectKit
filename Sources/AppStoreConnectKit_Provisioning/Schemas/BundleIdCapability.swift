import Foundation
import AppStoreConnectKit_Core

public struct BundleIdCapability: Hashable, Codable, Sendable {
    public var type: `Type` = .bundleIdCapabilities

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .bundleIdCapabilities,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension BundleIdCapability {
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
