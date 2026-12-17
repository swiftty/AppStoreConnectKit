import Foundation

public struct AppCustomProductPageLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppCustomProductPageLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appCustomProductPageLocalizations,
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

extension AppCustomProductPageLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var promotionalText: String?

        public init(promotionalText: String? = nil) {
            self.promotionalText = promotionalText
        }

        private enum CodingKeys: String, CodingKey {
            case promotionalText
        }
    }
}
