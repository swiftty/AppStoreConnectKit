import Foundation

public struct RetentionMessageLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension RetentionMessageLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .retentionMessageLocalizations,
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

extension RetentionMessageLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var header: String?

        public var body: String?

        public init(
            header: String? = nil,
            body: String? = nil
        ) {
            self.header = header
            self.body = body
        }

        private enum CodingKeys: String, CodingKey {
            case header
            case body
        }
    }
}
