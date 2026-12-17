import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionExperimentV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionExperimentV2CreateRequest {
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

extension AppStoreVersionExperimentV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var platform: Platform

        public var trafficProportion: Int

        public init(
            name: String,
            platform: Platform,
            trafficProportion: Int
        ) {
            self.name = name
            self.platform = platform
            self.trafficProportion = trafficProportion
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case trafficProportion
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AppStoreVersionExperimentV2CreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreVersionExperimentV2CreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppStoreVersionExperimentV2CreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
