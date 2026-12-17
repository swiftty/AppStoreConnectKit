import Foundation
import AppStoreConnectKit_Core

public struct BuildUploadCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildUploadCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildUploads

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .buildUploads,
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

extension BuildUploadCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildUploads
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var cfBundleShortVersionString: String

        public var cfBundleVersion: String

        public var platform: Platform

        public init(
            cfBundleShortVersionString: String,
            cfBundleVersion: String,
            platform: Platform
        ) {
            self.cfBundleShortVersionString = cfBundleShortVersionString
            self.cfBundleVersion = cfBundleVersion
            self.platform = platform
        }

        private enum CodingKeys: String, CodingKey {
            case cfBundleShortVersionString
            case cfBundleVersion
            case platform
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

extension BuildUploadCreateRequest.DataValue.Relationships {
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

extension BuildUploadCreateRequest.DataValue.Relationships.App {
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

extension BuildUploadCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
