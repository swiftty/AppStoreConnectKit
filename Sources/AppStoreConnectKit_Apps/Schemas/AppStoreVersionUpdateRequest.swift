import Foundation

public struct AppStoreVersionUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppStoreVersionUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var versionString: String?

        public var copyright: String?

        public var reviewType: ReviewType?

        public var releaseType: ReleaseType?

        public var earliestReleaseDate: String?

        @available(*, deprecated)
        public var usesIdfa: Bool?

        public var downloadable: Bool?

        public init(
            versionString: String? = nil,
            copyright: String? = nil,
            reviewType: ReviewType? = nil,
            releaseType: ReleaseType? = nil,
            earliestReleaseDate: String? = nil,
            usesIdfa: Bool? = nil,
            downloadable: Bool? = nil
        ) {
            self.versionString = versionString
            self.copyright = copyright
            self.reviewType = reviewType
            self.releaseType = releaseType
            self.earliestReleaseDate = earliestReleaseDate
            self.usesIdfa = usesIdfa
            self.downloadable = downloadable
        }

        private enum CodingKeys: String, CodingKey {
            case versionString
            case copyright
            case reviewType
            case releaseType
            case earliestReleaseDate
            case usesIdfa
            case downloadable
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var build: Build?

        public var appClipDefaultExperience: AppClipDefaultExperience?

        public init(
            build: Build? = nil,
            appClipDefaultExperience: AppClipDefaultExperience? = nil
        ) {
            self.build = build
            self.appClipDefaultExperience = appClipDefaultExperience
        }

        private enum CodingKeys: String, CodingKey {
            case build
            case appClipDefaultExperience
        }
    }
}

extension AppStoreVersionUpdateRequest.DataValue.Attributes {
    public struct ReviewType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appStore: Self { Self(rawValue: "APP_STORE") }
        public static var notarization: Self { Self(rawValue: "NOTARIZATION") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ReleaseType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var manual: Self { Self(rawValue: "MANUAL") }
        public static var afterApproval: Self { Self(rawValue: "AFTER_APPROVAL") }
        public static var scheduled: Self { Self(rawValue: "SCHEDULED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppStoreVersionUpdateRequest.DataValue.Relationships {
    public struct Build: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppClipDefaultExperience: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreVersionUpdateRequest.DataValue.Relationships.Build {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension AppStoreVersionUpdateRequest.DataValue.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension AppStoreVersionUpdateRequest.DataValue.Relationships.AppClipDefaultExperience {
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

extension AppStoreVersionUpdateRequest.DataValue.Relationships.AppClipDefaultExperience.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
