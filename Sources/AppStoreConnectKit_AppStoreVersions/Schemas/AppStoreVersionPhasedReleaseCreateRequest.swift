import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionPhasedReleaseCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionPhasedReleaseCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionPhasedReleases

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .appStoreVersionPhasedReleases,
            attributes: Attributes? = nil,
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

extension AppStoreVersionPhasedReleaseCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionPhasedReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var phasedReleaseState: PhasedReleaseState?

        public init(phasedReleaseState: PhasedReleaseState? = nil) {
            self.phasedReleaseState = phasedReleaseState
        }

        private enum CodingKeys: String, CodingKey {
            case phasedReleaseState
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

extension AppStoreVersionPhasedReleaseCreateRequest.DataValue.Relationships {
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

extension AppStoreVersionPhasedReleaseCreateRequest.DataValue.Relationships.AppStoreVersion {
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

extension AppStoreVersionPhasedReleaseCreateRequest.DataValue.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}
