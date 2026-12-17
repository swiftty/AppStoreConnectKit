import Foundation

public struct BuildAppEncryptionDeclarationLinkageRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildAppEncryptionDeclarationLinkageRequest {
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

extension BuildAppEncryptionDeclarationLinkageRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarations
    }
}
