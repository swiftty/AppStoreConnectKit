import Foundation

public struct BetaAppClipInvocationLocalizationInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .betaAppClipInvocationLocalizations

    public var id: String?

    public var attributes: Attributes

    public var relationships: Relationships?

    public init(
        type: `Type` = .betaAppClipInvocationLocalizations,
        id: String? = nil,
        attributes: Attributes,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
    }
}

extension BetaAppClipInvocationLocalizationInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocationLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var title: String

        public var locale: String

        public init(
            title: String,
            locale: String
        ) {
            self.title = title
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case title
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var betaAppClipInvocation: BetaAppClipInvocation?

        public init(betaAppClipInvocation: BetaAppClipInvocation? = nil) {
            self.betaAppClipInvocation = betaAppClipInvocation
        }

        private enum CodingKeys: String, CodingKey {
            case betaAppClipInvocation
        }
    }
}

extension BetaAppClipInvocationLocalizationInlineCreate.Relationships {
    public struct BetaAppClipInvocation: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaAppClipInvocationLocalizationInlineCreate.Relationships.BetaAppClipInvocation {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocations

        public var id: String

        public init(
            type: `Type` = .betaAppClipInvocations,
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

extension BetaAppClipInvocationLocalizationInlineCreate.Relationships.BetaAppClipInvocation.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocations
    }
}
