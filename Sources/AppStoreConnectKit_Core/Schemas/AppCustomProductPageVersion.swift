import Foundation

public struct AppCustomProductPageVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .appCustomProductPageVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appCustomProductPageVersions,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension AppCustomProductPageVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: String?

        public var state: State?

        public var deepLink: URL?

        public init(
            version: String? = nil,
            state: State? = nil,
            deepLink: URL? = nil
        ) {
            self.version = version
            self.state = state
            self.deepLink = deepLink
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case state
            case deepLink
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appCustomProductPage: AppCustomProductPage?

        public var appCustomProductPageLocalizations: AppCustomProductPageLocalizations?

        public init(
            appCustomProductPage: AppCustomProductPage? = nil,
            appCustomProductPageLocalizations: AppCustomProductPageLocalizations? = nil
        ) {
            self.appCustomProductPage = appCustomProductPage
            self.appCustomProductPageLocalizations = appCustomProductPageLocalizations
        }

        private enum CodingKeys: String, CodingKey {
            case appCustomProductPage
            case appCustomProductPageLocalizations
        }
    }
}

extension AppCustomProductPageVersion.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppCustomProductPageVersion.Relationships {
    public struct AppCustomProductPage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageLocalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension AppCustomProductPageVersion.Relationships.AppCustomProductPage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPages

        public var id: String

        public init(
            type: `Type` = .appCustomProductPages,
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

extension AppCustomProductPageVersion.Relationships.AppCustomProductPage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }
}

extension AppCustomProductPageVersion.Relationships.AppCustomProductPageLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageLocalizations

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageLocalizations,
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

extension AppCustomProductPageVersion.Relationships.AppCustomProductPageLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}
