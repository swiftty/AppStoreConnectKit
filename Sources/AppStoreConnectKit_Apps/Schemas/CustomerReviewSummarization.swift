import Foundation
import AppStoreConnectKit_Core

public struct CustomerReviewSummarization: Hashable, Codable, Sendable {
    public var type: `Type` = .customerReviewSummarizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .customerReviewSummarizations,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension CustomerReviewSummarization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviewSummarizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var createdDate: String?

        public var locale: String?

        public var platform: Platform?

        public var text: String?

        public init(
            createdDate: String? = nil,
            locale: String? = nil,
            platform: Platform? = nil,
            text: String? = nil
        ) {
            self.createdDate = createdDate
            self.locale = locale
            self.platform = platform
            self.text = text
        }

        private enum CodingKeys: String, CodingKey {
            case createdDate
            case locale
            case platform
            case text
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public init(territory: Territory? = nil) {
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case territory
        }
    }
}

extension CustomerReviewSummarization.Relationships {
    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CustomerReviewSummarization.Relationships.Territory {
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

extension CustomerReviewSummarization.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
