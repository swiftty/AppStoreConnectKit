import Foundation

public struct AppTagUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppTagUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appTags

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appTags,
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

extension AppTagUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appTags
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var visibleInAppStore: Bool?

        public init(visibleInAppStore: Bool? = nil) {
            self.visibleInAppStore = visibleInAppStore
        }

        private enum CodingKeys: String, CodingKey {
            case visibleInAppStore
        }
    }
}
