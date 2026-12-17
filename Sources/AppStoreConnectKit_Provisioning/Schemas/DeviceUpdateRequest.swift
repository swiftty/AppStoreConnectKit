import Foundation

public struct DeviceUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension DeviceUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .devices

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .devices,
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

extension DeviceUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case devices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var status: Status?

        public init(
            name: String? = nil,
            status: Status? = nil
        ) {
            self.name = name
            self.status = status
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case status
        }
    }
}

extension DeviceUpdateRequest.DataValue.Attributes {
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
