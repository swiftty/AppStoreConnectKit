import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionSubscriptionAvailabilityLinkageResponse: Hashable, Codable, Sendable {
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

extension SubscriptionSubscriptionAvailabilityLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionAvailabilities

        public var id: String

        public init(
            type: `Type` = .subscriptionAvailabilities,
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

extension SubscriptionSubscriptionAvailabilityLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionAvailabilities
    }
}
