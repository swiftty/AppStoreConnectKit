import Foundation
import AppStoreConnectKit_Core

public struct BundleIdCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BundleIdCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIds

        public var attributes: Attributes

        public init(
            type: `Type` = .bundleIds,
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

extension BundleIdCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var platform: BundleIdPlatform

        public var identifier: String

        public var seedId: String?

        public init(
            name: String,
            platform: BundleIdPlatform,
            identifier: String,
            seedId: String? = nil
        ) {
            self.name = name
            self.platform = platform
            self.identifier = identifier
            self.seedId = seedId
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case identifier
            case seedId
        }
    }
}
