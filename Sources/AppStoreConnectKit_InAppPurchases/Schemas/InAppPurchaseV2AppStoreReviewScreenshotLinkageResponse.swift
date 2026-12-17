import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseV2AppStoreReviewScreenshotLinkageResponse: Hashable, Codable, Sendable {
    public var data: DataValue

    public var links: DocumentLinks

    public init(
        data: DataValue,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}

extension InAppPurchaseV2AppStoreReviewScreenshotLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseAppStoreReviewScreenshots

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseAppStoreReviewScreenshots,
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

extension InAppPurchaseV2AppStoreReviewScreenshotLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseAppStoreReviewScreenshots
    }
}
