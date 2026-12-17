import Foundation

public struct AppClipAdvancedExperienceImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipAdvancedExperienceImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAdvancedExperienceImages

        public var attributes: Attributes

        public init(
            type: `Type` = .appClipAdvancedExperienceImages,
            attributes: Attributes
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension AppClipAdvancedExperienceImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAdvancedExperienceImages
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
}
