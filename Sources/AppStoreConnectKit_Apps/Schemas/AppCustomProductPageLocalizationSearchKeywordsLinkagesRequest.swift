import Foundation

public struct AppCustomProductPageLocalizationSearchKeywordsLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppCustomProductPageLocalizationSearchKeywordsLinkagesRequest {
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

extension AppCustomProductPageLocalizationSearchKeywordsLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appKeywords
    }
}
