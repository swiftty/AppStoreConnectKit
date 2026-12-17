import Foundation

public struct AppClipDefaultExperienceLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipDefaultExperienceLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperienceLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appClipDefaultExperienceLocalizations,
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

extension AppClipDefaultExperienceLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperienceLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var subtitle: String?

        public init(subtitle: String? = nil) {
            self.subtitle = subtitle
        }

        private enum CodingKeys: String, CodingKey {
            case subtitle
        }
    }
}
