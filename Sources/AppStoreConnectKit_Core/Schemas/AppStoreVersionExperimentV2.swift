import Foundation

public struct AppStoreVersionExperimentV2: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionExperiments

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionExperiments,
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

extension AppStoreVersionExperimentV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var platform: Platform?

        public var trafficProportion: Int?

        public var state: State?

        public var reviewRequired: Bool?

        public var startDate: String?

        public var endDate: String?

        public init(
            name: String? = nil,
            platform: Platform? = nil,
            trafficProportion: Int? = nil,
            state: State? = nil,
            reviewRequired: Bool? = nil,
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.name = name
            self.platform = platform
            self.trafficProportion = trafficProportion
            self.state = state
            self.reviewRequired = reviewRequired
            self.startDate = startDate
            self.endDate = endDate
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case trafficProportion
            case state
            case reviewRequired
            case startDate
            case endDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var latestControlVersion: LatestControlVersion?

        public var controlVersions: ControlVersions?

        public var appStoreVersionExperimentTreatments: AppStoreVersionExperimentTreatments?

        public init(
            app: App? = nil,
            latestControlVersion: LatestControlVersion? = nil,
            controlVersions: ControlVersions? = nil,
            appStoreVersionExperimentTreatments: AppStoreVersionExperimentTreatments? = nil
        ) {
            self.app = app
            self.latestControlVersion = latestControlVersion
            self.controlVersions = controlVersions
            self.appStoreVersionExperimentTreatments = appStoreVersionExperimentTreatments
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case latestControlVersion
            case controlVersions
            case appStoreVersionExperimentTreatments
        }
    }
}

extension AppStoreVersionExperimentV2.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var completed: Self { Self(rawValue: "COMPLETED") }
        public static var stopped: Self { Self(rawValue: "STOPPED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppStoreVersionExperimentV2.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct LatestControlVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ControlVersions: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }

    public struct AppStoreVersionExperimentTreatments: Hashable, Codable, Sendable {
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

extension AppStoreVersionExperimentV2.Relationships.App {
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

extension AppStoreVersionExperimentV2.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppStoreVersionExperimentV2.Relationships.LatestControlVersion {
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

extension AppStoreVersionExperimentV2.Relationships.LatestControlVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppStoreVersionExperimentV2.Relationships.ControlVersions {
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

extension AppStoreVersionExperimentV2.Relationships.ControlVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppStoreVersionExperimentV2.Relationships.AppStoreVersionExperimentTreatments {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperimentTreatments,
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

extension AppStoreVersionExperimentV2.Relationships.AppStoreVersionExperimentTreatments.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }
}
