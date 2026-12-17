import Foundation

public struct CustomerReviewResponseV1CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension CustomerReviewResponseV1CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .customerReviewResponses

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .customerReviewResponses,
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

extension CustomerReviewResponseV1CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviewResponses
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var responseBody: String

        public init(responseBody: String) {
            self.responseBody = responseBody
        }

        private enum CodingKeys: String, CodingKey {
            case responseBody
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var review: Review

        public init(review: Review) {
            self.review = review
        }

        private enum CodingKeys: String, CodingKey {
            case review
        }
    }
}

extension CustomerReviewResponseV1CreateRequest.DataValue.Relationships {
    public struct Review: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CustomerReviewResponseV1CreateRequest.DataValue.Relationships.Review {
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

extension CustomerReviewResponseV1CreateRequest.DataValue.Relationships.Review.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case customerReviews
    }
}
