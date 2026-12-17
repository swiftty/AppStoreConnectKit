import Foundation

public struct AppStoreVersionLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appStoreVersionLocalizations,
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

extension AppStoreVersionLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var description: String?

        public var keywords: String?

        public var marketingUrl: URL?

        public var promotionalText: String?

        public var supportUrl: URL?

        public var whatsNew: String?

        public init(
            description: String? = nil,
            keywords: String? = nil,
            marketingUrl: URL? = nil,
            promotionalText: String? = nil,
            supportUrl: URL? = nil,
            whatsNew: String? = nil
        ) {
            self.description = description
            self.keywords = keywords
            self.marketingUrl = marketingUrl
            self.promotionalText = promotionalText
            self.supportUrl = supportUrl
            self.whatsNew = whatsNew
        }

        private enum CodingKeys: String, CodingKey {
            case description
            case keywords
            case marketingUrl
            case promotionalText
            case supportUrl
            case whatsNew
        }
    }
}
