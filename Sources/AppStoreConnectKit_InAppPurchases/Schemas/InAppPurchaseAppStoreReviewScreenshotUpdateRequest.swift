import Foundation

public struct InAppPurchaseAppStoreReviewScreenshotUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseAppStoreReviewScreenshotUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseAppStoreReviewScreenshots

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .inAppPurchaseAppStoreReviewScreenshots,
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

extension InAppPurchaseAppStoreReviewScreenshotUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseAppStoreReviewScreenshots
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var sourceFileChecksum: String?

        public var uploaded: Bool?

        public init(
            sourceFileChecksum: String? = nil,
            uploaded: Bool? = nil
        ) {
            self.sourceFileChecksum = sourceFileChecksum
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case sourceFileChecksum
            case uploaded
        }
    }
}
