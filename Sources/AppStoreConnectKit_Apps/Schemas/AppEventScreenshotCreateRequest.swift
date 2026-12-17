import Foundation

public struct AppEventScreenshotCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEventScreenshotCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventScreenshots

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appEventScreenshots,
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

extension AppEventScreenshotCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventScreenshots
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public var appEventAssetType: AppEventAssetType

        public init(
            fileSize: Int,
            fileName: String,
            appEventAssetType: AppEventAssetType
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.appEventAssetType = appEventAssetType
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case appEventAssetType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appEventLocalization: AppEventLocalization

        public init(appEventLocalization: AppEventLocalization) {
            self.appEventLocalization = appEventLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case appEventLocalization
        }
    }
}

extension AppEventScreenshotCreateRequest.DataValue.Relationships {
    public struct AppEventLocalization: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppEventScreenshotCreateRequest.DataValue.Relationships.AppEventLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventLocalizations

        public var id: String

        public init(
            type: `Type` = .appEventLocalizations,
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

extension AppEventScreenshotCreateRequest.DataValue.Relationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}
