import Foundation

public struct SubscriptionPlanAvailabilityAvailableTerritoriesLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionPlanAvailabilityAvailableTerritoriesLinkagesRequest {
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

extension SubscriptionPlanAvailabilityAvailableTerritoriesLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
