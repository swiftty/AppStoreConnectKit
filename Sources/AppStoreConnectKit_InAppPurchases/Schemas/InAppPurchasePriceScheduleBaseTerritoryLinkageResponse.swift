import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchasePriceScheduleBaseTerritoryLinkageResponse: Hashable, Codable, Sendable {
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

extension InAppPurchasePriceScheduleBaseTerritoryLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension InAppPurchasePriceScheduleBaseTerritoryLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
