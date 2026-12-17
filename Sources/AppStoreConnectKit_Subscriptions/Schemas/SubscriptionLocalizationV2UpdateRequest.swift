import Foundation

public struct SubscriptionLocalizationV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionLocalizationV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionLocalizations,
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

extension SubscriptionLocalizationV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var description: String?

        public init(
            name: String? = nil,
            description: String? = nil
        ) {
            self.name = name
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case description
        }
    }
}
