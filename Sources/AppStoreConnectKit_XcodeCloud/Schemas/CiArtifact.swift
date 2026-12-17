import Foundation
import AppStoreConnectKit_Core

public struct CiArtifact: Hashable, Codable, Sendable {
    public var type: `Type` = .ciArtifacts

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciArtifacts,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension CiArtifact {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciArtifacts
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileType: FileType?

        public var fileName: String?

        public var fileSize: Int?

        public var downloadUrl: URL?

        public init(
            fileType: FileType? = nil,
            fileName: String? = nil,
            fileSize: Int? = nil,
            downloadUrl: URL? = nil
        ) {
            self.fileType = fileType
            self.fileName = fileName
            self.fileSize = fileSize
            self.downloadUrl = downloadUrl
        }

        private enum CodingKeys: String, CodingKey {
            case fileType
            case fileName
            case fileSize
            case downloadUrl
        }
    }
}

extension CiArtifact.Attributes {
    public struct FileType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var archive: Self { Self(rawValue: "ARCHIVE") }
        public static var archiveExport: Self { Self(rawValue: "ARCHIVE_EXPORT") }
        public static var logBundle: Self { Self(rawValue: "LOG_BUNDLE") }
        public static var resultBundle: Self { Self(rawValue: "RESULT_BUNDLE") }
        public static var testProducts: Self { Self(rawValue: "TEST_PRODUCTS") }
        public static var xcodebuildProducts: Self { Self(rawValue: "XCODEBUILD_PRODUCTS") }
        public static var stapledNotarizedArchive: Self { Self(rawValue: "STAPLED_NOTARIZED_ARCHIVE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
