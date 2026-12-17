import Foundation

public struct AppEventVideoClipCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEventVideoClipCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventVideoClips

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appEventVideoClips,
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

extension AppEventVideoClipCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventVideoClips
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public var previewFrameTimeCode: String?

        public var appEventAssetType: AppEventAssetType

        public init(
            fileSize: Int,
            fileName: String,
            previewFrameTimeCode: String? = nil,
            appEventAssetType: AppEventAssetType
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.previewFrameTimeCode = previewFrameTimeCode
            self.appEventAssetType = appEventAssetType
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case previewFrameTimeCode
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

extension AppEventVideoClipCreateRequest.DataValue.Relationships {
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

extension AppEventVideoClipCreateRequest.DataValue.Relationships.AppEventLocalization {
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

extension AppEventVideoClipCreateRequest.DataValue.Relationships.AppEventLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}
