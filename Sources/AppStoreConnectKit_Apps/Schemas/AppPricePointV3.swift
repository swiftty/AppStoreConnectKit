import Foundation
import AppStoreConnectKit_Core

public struct AppPricePointV3: Hashable, Codable, Sendable {
    public var type: `Type` = .appPricePoints

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appPricePoints,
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

extension AppPricePointV3 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPricePoints
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customerPrice: String?

        public var proceeds: String?

        public init(
            customerPrice: String? = nil,
            proceeds: String? = nil
        ) {
            self.customerPrice = customerPrice
            self.proceeds = proceeds
        }

        private enum CodingKeys: String, CodingKey {
            case customerPrice
            case proceeds
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var equalizations: Equalizations?

        public var territory: Territory?

        public init(
            app: App? = nil,
            equalizations: Equalizations? = nil,
            territory: Territory? = nil
        ) {
            self.app = app
            self.equalizations = equalizations
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case equalizations
            case territory
        }
    }
}

extension AppPricePointV3.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Equalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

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

extension AppPricePointV3.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppPricePointV3.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppPricePointV3.Relationships.Territory {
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

extension AppPricePointV3.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
