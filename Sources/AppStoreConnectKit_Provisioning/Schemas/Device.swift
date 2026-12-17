import Foundation
import AppStoreConnectKit_Core

public struct Device: Hashable, Codable, Sendable {
    public var type: `Type` = .devices

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .devices,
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

extension Device {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case devices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var platform: BundleIdPlatform?

        public var udid: String?

        public var deviceClass: DeviceClass?

        public var status: Status?

        public var model: String?

        public var addedDate: String?

        public init(
            name: String? = nil,
            platform: BundleIdPlatform? = nil,
            udid: String? = nil,
            deviceClass: DeviceClass? = nil,
            status: Status? = nil,
            model: String? = nil,
            addedDate: String? = nil
        ) {
            self.name = name
            self.platform = platform
            self.udid = udid
            self.deviceClass = deviceClass
            self.status = status
            self.model = model
            self.addedDate = addedDate
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case udid
            case deviceClass
            case status
            case model
            case addedDate
        }
    }
}

extension Device.Attributes {
    public struct DeviceClass: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appleVisionPro: Self { Self(rawValue: "APPLE_VISION_PRO") }
        public static var appleWatch: Self { Self(rawValue: "APPLE_WATCH") }
        public static var ipad: Self { Self(rawValue: "IPAD") }
        public static var iphone: Self { Self(rawValue: "IPHONE") }
        public static var ipod: Self { Self(rawValue: "IPOD") }
        public static var appleTv: Self { Self(rawValue: "APPLE_TV") }
        public static var mac: Self { Self(rawValue: "MAC") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Status: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var enabled: Self { Self(rawValue: "ENABLED") }
        public static var disabled: Self { Self(rawValue: "DISABLED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
