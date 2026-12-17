import Foundation

public struct ReviewSubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .reviewSubmissions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .reviewSubmissions,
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

extension ReviewSubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var platform: Platform?

        public var submittedDate: String?

        public var state: State?

        public init(
            platform: Platform? = nil,
            submittedDate: String? = nil,
            state: State? = nil
        ) {
            self.platform = platform
            self.submittedDate = submittedDate
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case platform
            case submittedDate
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var items: Items?

        public var appStoreVersionForReview: AppStoreVersionForReview?

        public var submittedByActor: SubmittedByActor?

        public var lastUpdatedByActor: LastUpdatedByActor?

        public init(
            app: App? = nil,
            items: Items? = nil,
            appStoreVersionForReview: AppStoreVersionForReview? = nil,
            submittedByActor: SubmittedByActor? = nil,
            lastUpdatedByActor: LastUpdatedByActor? = nil
        ) {
            self.app = app
            self.items = items
            self.appStoreVersionForReview = appStoreVersionForReview
            self.submittedByActor = submittedByActor
            self.lastUpdatedByActor = lastUpdatedByActor
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case items
            case appStoreVersionForReview
            case submittedByActor
            case lastUpdatedByActor
        }
    }
}

extension ReviewSubmission.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var unresolvedIssues: Self { Self(rawValue: "UNRESOLVED_ISSUES") }
        public static var canceling: Self { Self(rawValue: "CANCELING") }
        public static var completing: Self { Self(rawValue: "COMPLETING") }
        public static var complete: Self { Self(rawValue: "COMPLETE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension ReviewSubmission.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Items: Hashable, Codable, Sendable {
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

    public struct AppStoreVersionForReview: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SubmittedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct LastUpdatedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension ReviewSubmission.Relationships.App {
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

extension ReviewSubmission.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension ReviewSubmission.Relationships.Items {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .reviewSubmissionItems

        public var id: String

        public init(
            type: `Type` = .reviewSubmissionItems,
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

extension ReviewSubmission.Relationships.Items.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissionItems
    }
}

extension ReviewSubmission.Relationships.AppStoreVersionForReview {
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

extension ReviewSubmission.Relationships.AppStoreVersionForReview.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension ReviewSubmission.Relationships.SubmittedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension ReviewSubmission.Relationships.SubmittedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}

extension ReviewSubmission.Relationships.LastUpdatedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension ReviewSubmission.Relationships.LastUpdatedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}
