import Foundation

public struct AppCustomProductPageUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppCustomProductPageUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appCustomProductPages,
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

extension AppCustomProductPageUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var visible: Bool?

        public init(
            name: String? = nil,
            visible: Bool? = nil
        ) {
            self.name = name
            self.visible = visible
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case visible
        }
    }
}
