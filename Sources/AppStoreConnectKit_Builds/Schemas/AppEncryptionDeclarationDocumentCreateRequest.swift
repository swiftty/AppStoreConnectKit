import Foundation

public struct AppEncryptionDeclarationDocumentCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEncryptionDeclarationDocumentCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarationDocuments

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appEncryptionDeclarationDocuments,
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

extension AppEncryptionDeclarationDocumentCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarationDocuments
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

    public struct Relationships: Hashable, Codable, Sendable {
        public var appEncryptionDeclaration: AppEncryptionDeclaration

        public init(appEncryptionDeclaration: AppEncryptionDeclaration) {
            self.appEncryptionDeclaration = appEncryptionDeclaration
        }

        private enum CodingKeys: String, CodingKey {
            case appEncryptionDeclaration
        }
    }
}

extension AppEncryptionDeclarationDocumentCreateRequest.DataValue.Relationships {
    public struct AppEncryptionDeclaration: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppEncryptionDeclarationDocumentCreateRequest.DataValue.Relationships.AppEncryptionDeclaration {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarations

        public var id: String

        public init(
            type: `Type` = .appEncryptionDeclarations,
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

extension AppEncryptionDeclarationDocumentCreateRequest.DataValue.Relationships.AppEncryptionDeclaration.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }
}
