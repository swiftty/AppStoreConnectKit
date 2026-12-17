import Foundation

public struct BetaBuildLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaBuildLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaBuildLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .betaBuildLocalizations,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension BetaBuildLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaBuildLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var whatsNew: String?

        public var locale: String

        public init(
            whatsNew: String? = nil,
            locale: String
        ) {
            self.whatsNew = whatsNew
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case whatsNew
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var build: Build

        public init(build: Build) {
            self.build = build
        }

        private enum CodingKeys: String, CodingKey {
            case build
        }
    }
}

extension BetaBuildLocalizationCreateRequest.DataValue.Relationships {
    public struct Build: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaBuildLocalizationCreateRequest.DataValue.Relationships.Build {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension BetaBuildLocalizationCreateRequest.DataValue.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
