import Foundation

public struct CustomerReview: Hashable, Codable, Sendable {
    public var type: `Type` = .customerReviews

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .customerReviews,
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

extension CustomerReview {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviews
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var rating: Int?

        public var title: String?

        public var body: String?

        public var reviewerNickname: String?

        public var createdDate: String?

        public var territory: TerritoryCode?

        public init(
            rating: Int? = nil,
            title: String? = nil,
            body: String? = nil,
            reviewerNickname: String? = nil,
            createdDate: String? = nil,
            territory: TerritoryCode? = nil
        ) {
            self.rating = rating
            self.title = title
            self.body = body
            self.reviewerNickname = reviewerNickname
            self.createdDate = createdDate
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case rating
            case title
            case body
            case reviewerNickname
            case createdDate
            case territory
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var response: Response?

        public var reviewTerritory: ReviewTerritory?

        public init(
            response: Response? = nil,
            reviewTerritory: ReviewTerritory? = nil
        ) {
            self.response = response
            self.reviewTerritory = reviewTerritory
        }

        private enum CodingKeys: String, CodingKey {
            case response
            case reviewTerritory
        }
    }
}

extension CustomerReview.Relationships {
    public struct Response: Hashable, Codable, Sendable {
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

    public struct ReviewTerritory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CustomerReview.Relationships.Response {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .customerReviewResponses

        public var id: String

        public init(
            type: `Type` = .customerReviewResponses,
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

extension CustomerReview.Relationships.Response.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviewResponses
    }
}

extension CustomerReview.Relationships.ReviewTerritory {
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

extension CustomerReview.Relationships.ReviewTerritory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
