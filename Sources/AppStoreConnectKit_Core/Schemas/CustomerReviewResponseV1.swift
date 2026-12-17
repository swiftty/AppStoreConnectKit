import Foundation

public struct CustomerReviewResponseV1: Hashable, Codable, Sendable {
    public var type: `Type` = .customerReviewResponses

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .customerReviewResponses,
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

extension CustomerReviewResponseV1 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviewResponses
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var responseBody: String?

        public var lastModifiedDate: String?

        public var state: State?

        public init(
            responseBody: String? = nil,
            lastModifiedDate: String? = nil,
            state: State? = nil
        ) {
            self.responseBody = responseBody
            self.lastModifiedDate = lastModifiedDate
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case responseBody
            case lastModifiedDate
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var review: Review?

        public init(review: Review? = nil) {
            self.review = review
        }

        private enum CodingKeys: String, CodingKey {
            case review
        }
    }
}

extension CustomerReviewResponseV1.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var published: Self { Self(rawValue: "PUBLISHED") }
        public static var pendingPublish: Self { Self(rawValue: "PENDING_PUBLISH") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension CustomerReviewResponseV1.Relationships {
    public struct Review: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CustomerReviewResponseV1.Relationships.Review {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .customerReviews

        public var id: String

        public init(
            type: `Type` = .customerReviews,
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

extension CustomerReviewResponseV1.Relationships.Review.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviews
    }
}
