import Foundation

public struct AppPreviewCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppPreviewCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPreviews

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appPreviews,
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

extension AppPreviewCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviews
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public var previewFrameTimeCode: String?

        public var mimeType: String?

        public init(
            fileSize: Int,
            fileName: String,
            previewFrameTimeCode: String? = nil,
            mimeType: String? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.previewFrameTimeCode = previewFrameTimeCode
            self.mimeType = mimeType
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case previewFrameTimeCode
            case mimeType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appPreviewSet: AppPreviewSet

        public init(appPreviewSet: AppPreviewSet) {
            self.appPreviewSet = appPreviewSet
        }

        private enum CodingKeys: String, CodingKey {
            case appPreviewSet
        }
    }
}

extension AppPreviewCreateRequest.DataValue.Relationships {
    public struct AppPreviewSet: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppPreviewCreateRequest.DataValue.Relationships.AppPreviewSet {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPreviewSets

        public var id: String

        public init(
            type: `Type` = .appPreviewSets,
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

extension AppPreviewCreateRequest.DataValue.Relationships.AppPreviewSet.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviewSets
    }
}
