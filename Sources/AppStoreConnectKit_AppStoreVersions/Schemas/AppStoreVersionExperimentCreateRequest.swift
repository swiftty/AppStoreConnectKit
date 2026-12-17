import Foundation

public struct AppStoreVersionExperimentCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionExperimentCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appStoreVersionExperiments,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension AppStoreVersionExperimentCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var trafficProportion: Int

        public init(
            name: String,
            trafficProportion: Int
        ) {
            self.name = name
            self.trafficProportion = trafficProportion
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case trafficProportion
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersion: AppStoreVersion

        public init(appStoreVersion: AppStoreVersion) {
            self.appStoreVersion = appStoreVersion
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersion
        }
    }
}

extension AppStoreVersionExperimentCreateRequest.DataValue.Relationships {
    public struct AppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreVersionExperimentCreateRequest.DataValue.Relationships.AppStoreVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppStoreVersionExperimentCreateRequest.DataValue.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}
