import Foundation

public struct InAppPurchaseImageV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseImageV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseImages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .inAppPurchaseImages,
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

extension InAppPurchaseImageV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var uploaded: Bool?

        public init(uploaded: Bool? = nil) {
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case uploaded
        }
    }
}
