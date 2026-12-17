import Foundation

public struct BetaAppClipInvocation: Hashable, Codable, Sendable {
    public var type: `Type` = .betaAppClipInvocations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaAppClipInvocations,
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

extension BetaAppClipInvocation {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var url: URL?

        public init(url: URL? = nil) {
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case url
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var betaAppClipInvocationLocalizations: BetaAppClipInvocationLocalizations?

        public init(betaAppClipInvocationLocalizations: BetaAppClipInvocationLocalizations? = nil) {
            self.betaAppClipInvocationLocalizations = betaAppClipInvocationLocalizations
        }

        private enum CodingKeys: String, CodingKey {
            case betaAppClipInvocationLocalizations
        }
    }
}

extension BetaAppClipInvocation.Relationships {
    public struct BetaAppClipInvocationLocalizations: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }
}

extension BetaAppClipInvocation.Relationships.BetaAppClipInvocationLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocationLocalizations

        public var id: String

        public init(
            type: `Type` = .betaAppClipInvocationLocalizations,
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

extension BetaAppClipInvocation.Relationships.BetaAppClipInvocationLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocationLocalizations
    }
}
