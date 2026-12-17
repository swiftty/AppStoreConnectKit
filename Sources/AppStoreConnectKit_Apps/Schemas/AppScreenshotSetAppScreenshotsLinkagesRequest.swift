import Foundation

public struct AppScreenshotSetAppScreenshotsLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppScreenshotSetAppScreenshotsLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appScreenshots

        public var id: String

        public init(
            type: `Type` = .appScreenshots,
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

extension AppScreenshotSetAppScreenshotsLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshots
    }
}
