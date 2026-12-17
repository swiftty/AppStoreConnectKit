import Foundation

public struct InAppPurchaseAppStoreReviewScreenshotCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseAppStoreReviewScreenshotCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseAppStoreReviewScreenshots

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseAppStoreReviewScreenshots,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension InAppPurchaseAppStoreReviewScreenshotCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseAppStoreReviewScreenshots
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public init(
            fileSize: Int,
            fileName: String
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseV2: InAppPurchaseV2

        public init(inAppPurchaseV2: InAppPurchaseV2) {
            self.inAppPurchaseV2 = inAppPurchaseV2
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseV2
        }
    }
}

extension InAppPurchaseAppStoreReviewScreenshotCreateRequest.DataValue.Relationships {
    public struct InAppPurchaseV2: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseAppStoreReviewScreenshotCreateRequest.DataValue.Relationships.InAppPurchaseV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension InAppPurchaseAppStoreReviewScreenshotCreateRequest.DataValue.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}
