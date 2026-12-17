import Foundation
import AppStoreConnectKit_Core

public struct AppClipDefaultExperienceUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipDefaultExperienceUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperiences

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .appClipDefaultExperiences,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }
}

extension AppClipDefaultExperienceUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var action: AppClipAction?

        public init(action: AppClipAction? = nil) {
            self.action = action
        }

        private enum CodingKeys: String, CodingKey {
            case action
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var releaseWithAppStoreVersion: ReleaseWithAppStoreVersion?

        public init(releaseWithAppStoreVersion: ReleaseWithAppStoreVersion? = nil) {
            self.releaseWithAppStoreVersion = releaseWithAppStoreVersion
        }

        private enum CodingKeys: String, CodingKey {
            case releaseWithAppStoreVersion
        }
    }
}

extension AppClipDefaultExperienceUpdateRequest.DataValue.Relationships {
    public struct ReleaseWithAppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipDefaultExperienceUpdateRequest.DataValue.Relationships.ReleaseWithAppStoreVersion {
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

extension AppClipDefaultExperienceUpdateRequest.DataValue.Relationships.ReleaseWithAppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}
