import Foundation

public struct AppEventLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEventLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appEventLocalizations,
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

extension AppEventLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var shortDescription: String?

        public var longDescription: String?

        public init(
            name: String? = nil,
            shortDescription: String? = nil,
            longDescription: String? = nil
        ) {
            self.name = name
            self.shortDescription = shortDescription
            self.longDescription = longDescription
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case shortDescription
            case longDescription
        }
    }
}
