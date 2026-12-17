import Foundation

public struct AppPreviewUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppPreviewUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPreviews

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appPreviews,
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

extension AppPreviewUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviews
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var sourceFileChecksum: String?

        public var previewFrameTimeCode: String?

        public var uploaded: Bool?

        public init(
            sourceFileChecksum: String? = nil,
            previewFrameTimeCode: String? = nil,
            uploaded: Bool? = nil
        ) {
            self.sourceFileChecksum = sourceFileChecksum
            self.previewFrameTimeCode = previewFrameTimeCode
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case sourceFileChecksum
            case previewFrameTimeCode
            case uploaded
        }
    }
}
