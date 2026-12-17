import Foundation

public struct AppStoreVersionAppClipDefaultExperienceLinkageRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionAppClipDefaultExperienceLinkageRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperiences

        public var id: String

        public init(
            type: `Type` = .appClipDefaultExperiences,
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

extension AppStoreVersionAppClipDefaultExperienceLinkageRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
