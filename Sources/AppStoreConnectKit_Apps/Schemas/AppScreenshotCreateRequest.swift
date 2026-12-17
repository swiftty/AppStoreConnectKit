import Foundation

public struct AppScreenshotCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppScreenshotCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appScreenshots

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appScreenshots,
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

extension AppScreenshotCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshots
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
        public var appScreenshotSet: AppScreenshotSet

        public init(appScreenshotSet: AppScreenshotSet) {
            self.appScreenshotSet = appScreenshotSet
        }

        private enum CodingKeys: String, CodingKey {
            case appScreenshotSet
        }
    }
}

extension AppScreenshotCreateRequest.DataValue.Relationships {
    public struct AppScreenshotSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppScreenshotCreateRequest.DataValue.Relationships.AppScreenshotSet {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appScreenshotSets

        public var id: String

        public init(
            type: `Type` = .appScreenshotSets,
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

extension AppScreenshotCreateRequest.DataValue.Relationships.AppScreenshotSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }
}
