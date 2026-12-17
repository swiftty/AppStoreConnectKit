import Foundation

public struct BundleIdUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BundleIdUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIds

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .bundleIds,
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

extension BundleIdUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }

        private enum CodingKeys: String, CodingKey {
            case name
        }
    }
}
