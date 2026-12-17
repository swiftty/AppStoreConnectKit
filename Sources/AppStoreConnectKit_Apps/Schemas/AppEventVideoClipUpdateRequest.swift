import Foundation

public struct AppEventVideoClipUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEventVideoClipUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventVideoClips

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appEventVideoClips,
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

extension AppEventVideoClipUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventVideoClips
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var previewFrameTimeCode: String?

        public var uploaded: Bool?

        public init(
            previewFrameTimeCode: String? = nil,
            uploaded: Bool? = nil
        ) {
            self.previewFrameTimeCode = previewFrameTimeCode
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case previewFrameTimeCode
            case uploaded
        }
    }
}
