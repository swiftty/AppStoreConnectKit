import Foundation

public struct AppEncryptionDeclarationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEncryptionDeclarationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appEncryptionDeclarations,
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

extension AppEncryptionDeclarationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var appDescription: String

        public var containsProprietaryCryptography: Bool

        public var containsThirdPartyCryptography: Bool

        public var availableOnFrenchStore: Bool

        public init(
            appDescription: String,
            containsProprietaryCryptography: Bool,
            containsThirdPartyCryptography: Bool,
            availableOnFrenchStore: Bool
        ) {
            self.appDescription = appDescription
            self.containsProprietaryCryptography = containsProprietaryCryptography
            self.containsThirdPartyCryptography = containsThirdPartyCryptography
            self.availableOnFrenchStore = availableOnFrenchStore
        }

        private enum CodingKeys: String, CodingKey {
            case appDescription
            case containsProprietaryCryptography
            case containsThirdPartyCryptography
            case availableOnFrenchStore
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AppEncryptionDeclarationCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppEncryptionDeclarationCreateRequest.DataValue.Relationships.App {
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

extension AppEncryptionDeclarationCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
