import Foundation
import AppStoreConnectKit_Core

public struct AppClipDefaultExperienceCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipDefaultExperienceCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperiences

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .appClipDefaultExperiences,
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

extension AppClipDefaultExperienceCreateRequest.DataValue {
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
        public var appClip: AppClip

        public var releaseWithAppStoreVersion: ReleaseWithAppStoreVersion?

        public var appClipDefaultExperienceTemplate: AppClipDefaultExperienceTemplate?

        public init(
            appClip: AppClip,
            releaseWithAppStoreVersion: ReleaseWithAppStoreVersion? = nil,
            appClipDefaultExperienceTemplate: AppClipDefaultExperienceTemplate? = nil
        ) {
            self.appClip = appClip
            self.releaseWithAppStoreVersion = releaseWithAppStoreVersion
            self.appClipDefaultExperienceTemplate = appClipDefaultExperienceTemplate
        }

        private enum CodingKeys: String, CodingKey {
            case appClip
            case releaseWithAppStoreVersion
            case appClipDefaultExperienceTemplate
        }
    }
}

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships {
    public struct AppClip: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ReleaseWithAppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppClipDefaultExperienceTemplate: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships.AppClip {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClips

        public var id: String

        public init(
            type: `Type` = .appClips,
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

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships.AppClip.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClips
    }
}

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships.ReleaseWithAppStoreVersion {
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

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships.ReleaseWithAppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships.AppClipDefaultExperienceTemplate {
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

extension AppClipDefaultExperienceCreateRequest.DataValue.Relationships.AppClipDefaultExperienceTemplate.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
