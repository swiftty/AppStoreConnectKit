import Foundation

public struct SubscriptionGroupLocalizationV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionGroupLocalizationV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionGroupLocalizations,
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

extension SubscriptionGroupLocalizationV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var customAppName: String?

        public init(
            name: String? = nil,
            customAppName: String? = nil
        ) {
            self.name = name
            self.customAppName = customAppName
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customAppName
        }
    }
}
