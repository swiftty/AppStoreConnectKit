import Foundation
import AppStoreConnectKit_Core

public struct CiTestResult: Hashable, Codable, Sendable {
    public var type: `Type` = .ciTestResults

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciTestResults,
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

extension CiTestResult {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciTestResults
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var className: String?

        public var name: String?

        public var status: CiTestStatus?

        public var fileSource: FileLocation?

        public var message: String?

        public var destinationTestResults: [DestinationTestResults]?

        public init(
            className: String? = nil,
            name: String? = nil,
            status: CiTestStatus? = nil,
            fileSource: FileLocation? = nil,
            message: String? = nil,
            destinationTestResults: [DestinationTestResults]? = nil
        ) {
            self.className = className
            self.name = name
            self.status = status
            self.fileSource = fileSource
            self.message = message
            self.destinationTestResults = destinationTestResults
        }

        private enum CodingKeys: String, CodingKey {
            case className
            case name
            case status
            case fileSource
            case message
            case destinationTestResults
        }
    }
}

extension CiTestResult.Attributes {
    public struct DestinationTestResults: Hashable, Codable, Sendable {
        public var uuid: String?

        public var deviceName: String?

        public var osVersion: String?

        public var status: CiTestStatus?

        public var duration: Double?

        public init(
            uuid: String? = nil,
            deviceName: String? = nil,
            osVersion: String? = nil,
            status: CiTestStatus? = nil,
            duration: Double? = nil
        ) {
            self.uuid = uuid
            self.deviceName = deviceName
            self.osVersion = osVersion
            self.status = status
            self.duration = duration
        }

        private enum CodingKeys: String, CodingKey {
            case uuid
            case deviceName
            case osVersion
            case status
            case duration
        }
    }
}
