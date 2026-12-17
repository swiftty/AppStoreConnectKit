import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetUploadFileUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BackgroundAssetUploadFileUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssetUploadFiles

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .backgroundAssetUploadFiles,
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

extension BackgroundAssetUploadFileUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssetUploadFiles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var sourceFileChecksum: String?

        public var sourceFileChecksums: Checksums?

        public var uploaded: Bool?

        public init(
            sourceFileChecksum: String? = nil,
            sourceFileChecksums: Checksums? = nil,
            uploaded: Bool? = nil
        ) {
            self.sourceFileChecksum = sourceFileChecksum
            self.sourceFileChecksums = sourceFileChecksums
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case sourceFileChecksum
            case sourceFileChecksums
            case uploaded
        }
    }
}
