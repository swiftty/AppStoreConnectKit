import Foundation

public struct BetaBuildLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaBuildLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaBuildLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaBuildLocalizations,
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

extension BetaBuildLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaBuildLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var whatsNew: String?

        public init(whatsNew: String? = nil) {
            self.whatsNew = whatsNew
        }

        private enum CodingKeys: String, CodingKey {
            case whatsNew
        }
    }
}
