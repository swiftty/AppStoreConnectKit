import Foundation

public struct AppClipHeaderImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipHeaderImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipHeaderImages

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appClipHeaderImages,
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

extension AppClipHeaderImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipHeaderImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public init(
            fileSize: Int,
            fileName: String
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClipDefaultExperienceLocalization: AppClipDefaultExperienceLocalization

        public init(appClipDefaultExperienceLocalization: AppClipDefaultExperienceLocalization) {
            self.appClipDefaultExperienceLocalization = appClipDefaultExperienceLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDefaultExperienceLocalization
        }
    }
}

extension AppClipHeaderImageCreateRequest.DataValue.Relationships {
    public struct AppClipDefaultExperienceLocalization: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipHeaderImageCreateRequest.DataValue.Relationships.AppClipDefaultExperienceLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperienceLocalizations

        public var id: String

        public init(
            type: `Type` = .appClipDefaultExperienceLocalizations,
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

extension AppClipHeaderImageCreateRequest.DataValue.Relationships.AppClipDefaultExperienceLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperienceLocalizations
    }
}
