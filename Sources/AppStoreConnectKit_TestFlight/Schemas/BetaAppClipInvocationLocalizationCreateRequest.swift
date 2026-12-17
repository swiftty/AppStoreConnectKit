import Foundation

public struct BetaAppClipInvocationLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaAppClipInvocationLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocationLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .betaAppClipInvocationLocalizations,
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

extension BetaAppClipInvocationLocalizationCreateRequest.DataValue {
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
        public var betaAppClipInvocation: BetaAppClipInvocation

        public init(betaAppClipInvocation: BetaAppClipInvocation) {
            self.betaAppClipInvocation = betaAppClipInvocation
        }

        private enum CodingKeys: String, CodingKey {
            case betaAppClipInvocation
        }
    }
}

extension BetaAppClipInvocationLocalizationCreateRequest.DataValue.Relationships {
    public struct BetaAppClipInvocation: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaAppClipInvocationLocalizationCreateRequest.DataValue.Relationships.BetaAppClipInvocation {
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

extension BetaAppClipInvocationLocalizationCreateRequest.DataValue.Relationships.BetaAppClipInvocation.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocations
    }
}
