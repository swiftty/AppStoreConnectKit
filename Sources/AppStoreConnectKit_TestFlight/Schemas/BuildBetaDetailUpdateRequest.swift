import Foundation

public struct BuildBetaDetailUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildBetaDetailUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildBetaDetails

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .buildBetaDetails,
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

extension BuildBetaDetailUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBetaDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var autoNotifyEnabled: Bool?

        public init(autoNotifyEnabled: Bool? = nil) {
            self.autoNotifyEnabled = autoNotifyEnabled
        }

        private enum CodingKeys: String, CodingKey {
            case autoNotifyEnabled
        }
    }
}
