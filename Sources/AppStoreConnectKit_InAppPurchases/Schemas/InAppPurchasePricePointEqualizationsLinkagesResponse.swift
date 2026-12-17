import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchasePricePointEqualizationsLinkagesResponse: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [DataValue],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
    }
}

extension InAppPurchasePricePointEqualizationsLinkagesResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePricePoints

        public var id: String

        public init(
            type: `Type` = .inAppPurchasePricePoints,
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

extension InAppPurchasePricePointEqualizationsLinkagesResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePricePoints
    }
}
