import Foundation

public struct AppPreviewSetAppPreviewsLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppPreviewSetAppPreviewsLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPreviews

        public var id: String

        public init(
            type: `Type` = .appPreviews,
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

extension AppPreviewSetAppPreviewsLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPreviews
    }
}
