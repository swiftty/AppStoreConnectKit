import Foundation

public struct SandboxTestersClearPurchaseHistoryRequestV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SandboxTestersClearPurchaseHistoryRequestV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .sandboxTestersClearPurchaseHistoryRequest

        public var relationships: Relationships

        public init(
            type: `Type` = .sandboxTestersClearPurchaseHistoryRequest,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension SandboxTestersClearPurchaseHistoryRequestV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case sandboxTestersClearPurchaseHistoryRequest
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var sandboxTesters: SandboxTesters

        public init(sandboxTesters: SandboxTesters) {
            self.sandboxTesters = sandboxTesters
        }

        private enum CodingKeys: String, CodingKey {
            case sandboxTesters
        }
    }
}

extension SandboxTestersClearPurchaseHistoryRequestV2CreateRequest.DataValue.Relationships {
    public struct SandboxTesters: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SandboxTestersClearPurchaseHistoryRequestV2CreateRequest.DataValue.Relationships.SandboxTesters {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .sandboxTesters

        public var id: String

        public init(
            type: `Type` = .sandboxTesters,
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

extension SandboxTestersClearPurchaseHistoryRequestV2CreateRequest.DataValue.Relationships.SandboxTesters.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case sandboxTesters
    }
}
