import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppStoreVersionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var platform: Platform

        public var versionString: String

        public var copyright: String?

        public var reviewType: ReviewType?

        public var releaseType: ReleaseType?

        public var earliestReleaseDate: String?

        @available(*, deprecated)
        public var usesIdfa: Bool?

        public init(
            platform: Platform,
            versionString: String,
            copyright: String? = nil,
            reviewType: ReviewType? = nil,
            releaseType: ReleaseType? = nil,
            earliestReleaseDate: String? = nil,
            usesIdfa: Bool? = nil
        ) {
            self.platform = platform
            self.versionString = versionString
            self.copyright = copyright
            self.reviewType = reviewType
            self.releaseType = releaseType
            self.earliestReleaseDate = earliestReleaseDate
            self.usesIdfa = usesIdfa
        }

        private enum CodingKeys: String, CodingKey {
            case platform
            case versionString
            case copyright
            case reviewType
            case releaseType
            case earliestReleaseDate
            case usesIdfa
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var appStoreVersionLocalizations: AppStoreVersionLocalizations?

        public var build: Build?

        public init(
            app: App,
            appStoreVersionLocalizations: AppStoreVersionLocalizations? = nil,
            build: Build? = nil
        ) {
            self.app = app
            self.appStoreVersionLocalizations = appStoreVersionLocalizations
            self.build = build
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case appStoreVersionLocalizations
            case build
        }
    }
}

extension AppStoreVersionCreateRequest.DataValue.Attributes {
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

extension AppStoreVersionCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionLocalizations: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Build: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreVersionCreateRequest.DataValue.Relationships.App {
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

extension AppStoreVersionCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppStoreVersionCreateRequest.DataValue.Relationships.AppStoreVersionLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionLocalizations

        public var id: String

        public init(
            type: `Type` = .appStoreVersionLocalizations,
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

extension AppStoreVersionCreateRequest.DataValue.Relationships.AppStoreVersionLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppStoreVersionCreateRequest.DataValue.Relationships.Build {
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

extension AppStoreVersionCreateRequest.DataValue.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
