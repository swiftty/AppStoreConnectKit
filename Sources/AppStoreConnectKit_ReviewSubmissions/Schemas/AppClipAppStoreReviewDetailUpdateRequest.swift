import Foundation

public struct AppClipAppStoreReviewDetailUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipAppStoreReviewDetailUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAppStoreReviewDetails

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appClipAppStoreReviewDetails,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension AppClipAppStoreReviewDetailUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAppStoreReviewDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var invocationUrls: [URL]?

        public init(invocationUrls: [URL]? = nil) {
            self.invocationUrls = invocationUrls
        }

        private enum CodingKeys: String, CodingKey {
            case invocationUrls
        }
    }
}
