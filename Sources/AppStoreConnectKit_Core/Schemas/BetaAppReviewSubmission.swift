import Foundation

public struct BetaAppReviewSubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .betaAppReviewSubmissions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaAppReviewSubmissions,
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

extension BetaAppReviewSubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppReviewSubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var betaReviewState: BetaReviewState?

        public var submittedDate: String?

        public init(
            betaReviewState: BetaReviewState? = nil,
            submittedDate: String? = nil
        ) {
            self.betaReviewState = betaReviewState
            self.submittedDate = submittedDate
        }

        private enum CodingKeys: String, CodingKey {
            case betaReviewState
            case submittedDate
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

extension BetaAppReviewSubmission.Relationships {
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

extension BetaAppReviewSubmission.Relationships.Build {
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

extension BetaAppReviewSubmission.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
