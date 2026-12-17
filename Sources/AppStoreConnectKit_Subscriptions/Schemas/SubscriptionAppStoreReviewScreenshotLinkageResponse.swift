import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionAppStoreReviewScreenshotLinkageResponse: Hashable, Codable, Sendable {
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

extension SubscriptionAppStoreReviewScreenshotLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionAppStoreReviewScreenshots

        public var id: String

        public init(
            type: `Type` = .subscriptionAppStoreReviewScreenshots,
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

extension SubscriptionAppStoreReviewScreenshotLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionAppStoreReviewScreenshots
    }
}
