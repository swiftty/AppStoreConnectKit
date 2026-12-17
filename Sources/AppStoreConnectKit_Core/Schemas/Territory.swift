import Foundation

public struct Territory: Hashable, Codable, Sendable {
    public var type: `Type` = .territories

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .territories,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension Territory {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var currency: String?

        public init(currency: String? = nil) {
            self.currency = currency
        }

        private enum CodingKeys: String, CodingKey {
            case currency
        }
    }
}
