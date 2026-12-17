import Foundation
import AppStoreConnectKit_Core

public struct DeviceCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension DeviceCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .devices

        public var attributes: Attributes

        public init(
            type: `Type` = .devices,
            attributes: Attributes
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension DeviceCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case devices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var platform: BundleIdPlatform

        public var udid: String

        public init(
            name: String,
            platform: BundleIdPlatform,
            udid: String
        ) {
            self.name = name
            self.platform = platform
            self.udid = udid
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case udid
        }
    }
}
