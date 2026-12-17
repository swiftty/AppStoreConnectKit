import Foundation

public struct BetaAppReviewSubmissionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaAppReviewSubmissionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppReviewSubmissions

        public var relationships: Relationships

        public init(
            type: `Type` = .betaAppReviewSubmissions,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension BetaAppReviewSubmissionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppReviewSubmissions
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

extension BetaAppReviewSubmissionCreateRequest.DataValue.Relationships {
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

extension BetaAppReviewSubmissionCreateRequest.DataValue.Relationships.Build {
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

extension BetaAppReviewSubmissionCreateRequest.DataValue.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
