import Foundation

public struct BetaAppClipInvocationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaAppClipInvocationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaAppClipInvocations,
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

extension BetaAppClipInvocationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var url: URL?

        public init(url: URL? = nil) {
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case url
        }
    }
}
