import Foundation

public struct AndroidToIosAppMappingDetailCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AndroidToIosAppMappingDetailCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .androidToIosAppMappingDetails

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .androidToIosAppMappingDetails,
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

extension AndroidToIosAppMappingDetailCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case androidToIosAppMappingDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var packageName: String

        public var appSigningKeyPublicCertificateSha256Fingerprints: [String]

        public init(
            packageName: String,
            appSigningKeyPublicCertificateSha256Fingerprints: [String]
        ) {
            self.packageName = packageName
            self.appSigningKeyPublicCertificateSha256Fingerprints = appSigningKeyPublicCertificateSha256Fingerprints
        }

        private enum CodingKeys: String, CodingKey {
            case packageName
            case appSigningKeyPublicCertificateSha256Fingerprints
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AndroidToIosAppMappingDetailCreateRequest.DataValue.Relationships {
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

extension AndroidToIosAppMappingDetailCreateRequest.DataValue.Relationships.App {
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

extension AndroidToIosAppMappingDetailCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
