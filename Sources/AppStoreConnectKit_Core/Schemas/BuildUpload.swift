import Foundation

public struct BuildUpload: Hashable, Codable, Sendable {
    public var type: `Type` = .buildUploads

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildUploads,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension BuildUpload {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploads
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var cfBundleShortVersionString: String?

        public var cfBundleVersion: String?

        public var createdDate: String?

        public var state: State?

        public var platform: Platform?

        public var uploadedDate: String?

        public init(
            cfBundleShortVersionString: String? = nil,
            cfBundleVersion: String? = nil,
            createdDate: String? = nil,
            state: State? = nil,
            platform: Platform? = nil,
            uploadedDate: String? = nil
        ) {
            self.cfBundleShortVersionString = cfBundleShortVersionString
            self.cfBundleVersion = cfBundleVersion
            self.createdDate = createdDate
            self.state = state
            self.platform = platform
            self.uploadedDate = uploadedDate
        }

        private enum CodingKeys: String, CodingKey {
            case cfBundleShortVersionString
            case cfBundleVersion
            case createdDate
            case state
            case platform
            case uploadedDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var build: Build?

        public var assetFile: AssetFile?

        public var assetDescriptionFile: AssetDescriptionFile?

        public var assetSpiFile: AssetSpiFile?

        public var buildUploadFiles: BuildUploadFiles?

        public init(
            build: Build? = nil,
            assetFile: AssetFile? = nil,
            assetDescriptionFile: AssetDescriptionFile? = nil,
            assetSpiFile: AssetSpiFile? = nil,
            buildUploadFiles: BuildUploadFiles? = nil
        ) {
            self.build = build
            self.assetFile = assetFile
            self.assetDescriptionFile = assetDescriptionFile
            self.assetSpiFile = assetSpiFile
            self.buildUploadFiles = buildUploadFiles
        }

        private enum CodingKeys: String, CodingKey {
            case build
            case assetFile
            case assetDescriptionFile
            case assetSpiFile
            case buildUploadFiles
        }
    }
}

extension BuildUpload.Attributes {
    public struct State: Hashable, Codable, Sendable {
        public var errors: [StateDetail]?

        public var warnings: [StateDetail]?

        public var infos: [StateDetail]?

        public var state: BuildUploadState?

        public init(
            errors: [StateDetail]? = nil,
            warnings: [StateDetail]? = nil,
            infos: [StateDetail]? = nil,
            state: BuildUploadState? = nil
        ) {
            self.errors = errors
            self.warnings = warnings
            self.infos = infos
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case errors
            case warnings
            case infos
            case state
        }
    }
}

extension BuildUpload.Relationships {
    public struct Build: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AssetFile: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AssetDescriptionFile: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AssetSpiFile: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BuildUploadFiles: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension BuildUpload.Relationships.Build {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension BuildUpload.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension BuildUpload.Relationships.AssetFile {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploadFiles

        public var id: String

        public init(
            type: `Type` = .buildUploadFiles,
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

extension BuildUpload.Relationships.AssetFile.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploadFiles
    }
}

extension BuildUpload.Relationships.AssetDescriptionFile {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploadFiles

        public var id: String

        public init(
            type: `Type` = .buildUploadFiles,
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

extension BuildUpload.Relationships.AssetDescriptionFile.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploadFiles
    }
}

extension BuildUpload.Relationships.AssetSpiFile {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploadFiles

        public var id: String

        public init(
            type: `Type` = .buildUploadFiles,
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

extension BuildUpload.Relationships.AssetSpiFile.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploadFiles
    }
}
