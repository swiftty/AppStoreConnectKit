import Foundation

public struct BuildBetaDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .buildBetaDetails

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildBetaDetails,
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

extension BuildBetaDetail {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBetaDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var autoNotifyEnabled: Bool?

        public var internalBuildState: InternalBetaState?

        public var externalBuildState: ExternalBetaState?

        public init(
            autoNotifyEnabled: Bool? = nil,
            internalBuildState: InternalBetaState? = nil,
            externalBuildState: ExternalBetaState? = nil
        ) {
            self.autoNotifyEnabled = autoNotifyEnabled
            self.internalBuildState = internalBuildState
            self.externalBuildState = externalBuildState
        }

        private enum CodingKeys: String, CodingKey {
            case autoNotifyEnabled
            case internalBuildState
            case externalBuildState
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var build: Build?

        public init(build: Build? = nil) {
            self.build = build
        }

        private enum CodingKeys: String, CodingKey {
            case build
        }
    }
}

extension BuildBetaDetail.Relationships {
    public struct Build: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension BuildBetaDetail.Relationships.Build {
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

extension BuildBetaDetail.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
