import Foundation

public struct AppCustomProductPageVersionUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppCustomProductPageVersionUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageVersions

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appCustomProductPageVersions,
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

extension AppCustomProductPageVersionUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deepLink: URL?

        public init(deepLink: URL? = nil) {
            self.deepLink = deepLink
        }

        private enum CodingKeys: String, CodingKey {
            case deepLink
        }
    }
}
