import Foundation

public struct BuildUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .builds,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }
}

extension BuildUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var expired: Bool?

        public var usesNonExemptEncryption: Bool?

        public init(
            expired: Bool? = nil,
            usesNonExemptEncryption: Bool? = nil
        ) {
            self.expired = expired
            self.usesNonExemptEncryption = usesNonExemptEncryption
        }

        private enum CodingKeys: String, CodingKey {
            case expired
            case usesNonExemptEncryption
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appEncryptionDeclaration: AppEncryptionDeclaration?

        public init(appEncryptionDeclaration: AppEncryptionDeclaration? = nil) {
            self.appEncryptionDeclaration = appEncryptionDeclaration
        }

        private enum CodingKeys: String, CodingKey {
            case appEncryptionDeclaration
        }
    }
}

extension BuildUpdateRequest.DataValue.Relationships {
    public struct AppEncryptionDeclaration: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BuildUpdateRequest.DataValue.Relationships.AppEncryptionDeclaration {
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

extension BuildUpdateRequest.DataValue.Relationships.AppEncryptionDeclaration.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }
}
