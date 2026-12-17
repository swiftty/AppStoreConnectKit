import Foundation
import AppStoreConnectKit_Core

public struct BuildUploadFileUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildUploadFileUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploadFiles

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .buildUploadFiles,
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

extension BuildUploadFileUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploadFiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var sourceFileChecksums: Checksums?

        public var uploaded: Bool?

        public init(
            sourceFileChecksums: Checksums? = nil,
            uploaded: Bool? = nil
        ) {
            self.sourceFileChecksums = sourceFileChecksums
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case sourceFileChecksums
            case uploaded
        }
    }
}
