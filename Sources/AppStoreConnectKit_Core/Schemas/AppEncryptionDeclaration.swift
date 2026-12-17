import Foundation

public struct AppEncryptionDeclaration: Hashable, Codable, Sendable {
    public var type: `Type` = .appEncryptionDeclarations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appEncryptionDeclarations,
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

extension AppEncryptionDeclaration {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var appDescription: String?

        public var createdDate: String?

        @available(*, deprecated)
        public var usesEncryption: Bool?

        public var exempt: Bool?

        public var containsProprietaryCryptography: Bool?

        public var containsThirdPartyCryptography: Bool?

        public var availableOnFrenchStore: Bool?

        @available(*, deprecated)
        public var platform: Platform?

        @available(*, deprecated)
        public var uploadedDate: String?

        @available(*, deprecated)
        public var documentUrl: String?

        @available(*, deprecated)
        public var documentName: String?

        @available(*, deprecated)
        public var documentType: String?

        public var appEncryptionDeclarationState: AppEncryptionDeclarationState?

        public var codeValue: String?

        public init(
            appDescription: String? = nil,
            createdDate: String? = nil,
            usesEncryption: Bool? = nil,
            exempt: Bool? = nil,
            containsProprietaryCryptography: Bool? = nil,
            containsThirdPartyCryptography: Bool? = nil,
            availableOnFrenchStore: Bool? = nil,
            platform: Platform? = nil,
            uploadedDate: String? = nil,
            documentUrl: String? = nil,
            documentName: String? = nil,
            documentType: String? = nil,
            appEncryptionDeclarationState: AppEncryptionDeclarationState? = nil,
            codeValue: String? = nil
        ) {
            self.appDescription = appDescription
            self.createdDate = createdDate
            self.usesEncryption = usesEncryption
            self.exempt = exempt
            self.containsProprietaryCryptography = containsProprietaryCryptography
            self.containsThirdPartyCryptography = containsThirdPartyCryptography
            self.availableOnFrenchStore = availableOnFrenchStore
            self.platform = platform
            self.uploadedDate = uploadedDate
            self.documentUrl = documentUrl
            self.documentName = documentName
            self.documentType = documentType
            self.appEncryptionDeclarationState = appEncryptionDeclarationState
            self.codeValue = codeValue
        }

        private enum CodingKeys: String, CodingKey {
            case appDescription
            case createdDate
            case usesEncryption
            case exempt
            case containsProprietaryCryptography
            case containsThirdPartyCryptography
            case availableOnFrenchStore
            case platform
            case uploadedDate
            case documentUrl
            case documentName
            case documentType
            case appEncryptionDeclarationState
            case codeValue
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var app: App?

        @available(*, deprecated)
        public var builds: Builds?

        public var appEncryptionDeclarationDocument: AppEncryptionDeclarationDocument?

        public init(
            app: App? = nil,
            builds: Builds? = nil,
            appEncryptionDeclarationDocument: AppEncryptionDeclarationDocument? = nil
        ) {
            self.app = app
            self.builds = builds
            self.appEncryptionDeclarationDocument = appEncryptionDeclarationDocument
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case builds
            case appEncryptionDeclarationDocument
        }
    }
}

extension AppEncryptionDeclaration.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct Builds: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct AppEncryptionDeclarationDocument: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension AppEncryptionDeclaration.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppEncryptionDeclaration.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppEncryptionDeclaration.Relationships.Builds {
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

extension AppEncryptionDeclaration.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension AppEncryptionDeclaration.Relationships.AppEncryptionDeclarationDocument {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarationDocuments

        public var id: String

        public init(
            type: `Type` = .appEncryptionDeclarationDocuments,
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

extension AppEncryptionDeclaration.Relationships.AppEncryptionDeclarationDocument.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarationDocuments
    }
}
