import Foundation

public struct AppStoreVersionExperimentV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionExperimentV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appStoreVersionExperiments,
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

extension AppStoreVersionExperimentV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var trafficProportion: Int?

        public var started: Bool?

        public init(
            name: String? = nil,
            trafficProportion: Int? = nil,
            started: Bool? = nil
        ) {
            self.name = name
            self.trafficProportion = trafficProportion
            self.started = started
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case trafficProportion
            case started
        }
    }
}
