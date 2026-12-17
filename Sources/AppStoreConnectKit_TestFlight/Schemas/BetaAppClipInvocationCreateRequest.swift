import Foundation

public struct BetaAppClipInvocationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [BetaAppClipInvocationLocalizationInlineCreate]?

    public init(
        data: DataValue,
        included: [BetaAppClipInvocationLocalizationInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension BetaAppClipInvocationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .betaAppClipInvocations,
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

extension BetaAppClipInvocationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var url: URL

        public init(url: URL) {
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case url
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var buildBundle: BuildBundle

        public var betaAppClipInvocationLocalizations: BetaAppClipInvocationLocalizations

        public init(
            buildBundle: BuildBundle,
            betaAppClipInvocationLocalizations: BetaAppClipInvocationLocalizations
        ) {
            self.buildBundle = buildBundle
            self.betaAppClipInvocationLocalizations = betaAppClipInvocationLocalizations
        }

        private enum CodingKeys: String, CodingKey {
            case buildBundle
            case betaAppClipInvocationLocalizations
        }
    }
}

extension BetaAppClipInvocationCreateRequest.DataValue.Relationships {
    public struct BuildBundle: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BetaAppClipInvocationLocalizations: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaAppClipInvocationCreateRequest.DataValue.Relationships.BuildBundle {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildBundles

        public var id: String

        public init(
            type: `Type` = .buildBundles,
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

extension BetaAppClipInvocationCreateRequest.DataValue.Relationships.BuildBundle.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBundles
    }
}

extension BetaAppClipInvocationCreateRequest.DataValue.Relationships.BetaAppClipInvocationLocalizations {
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

extension BetaAppClipInvocationCreateRequest.DataValue.Relationships.BetaAppClipInvocationLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocationLocalizations
    }
}
