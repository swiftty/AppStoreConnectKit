import Foundation

public struct AppStoreVersionLocalizationSearchKeywordsLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionLocalizationSearchKeywordsLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appKeywords

        public var id: String

        public init(
            type: `Type` = .appKeywords,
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

extension AppStoreVersionLocalizationSearchKeywordsLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appKeywords
    }
}
