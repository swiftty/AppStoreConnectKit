import Foundation

public struct AppStoreVersionExperimentTreatment: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionExperimentTreatments

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionExperimentTreatments,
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

extension AppStoreVersionExperimentTreatment {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var appIcon: ImageAsset?

        public var appIconName: String?

        public var promotedDate: String?

        public init(
            name: String? = nil,
            appIcon: ImageAsset? = nil,
            appIconName: String? = nil,
            promotedDate: String? = nil
        ) {
            self.name = name
            self.appIcon = appIcon
            self.appIconName = appIconName
            self.promotedDate = promotedDate
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case appIcon
            case appIconName
            case promotedDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersionExperiment: AppStoreVersionExperiment?

        public var appStoreVersionExperimentV2: AppStoreVersionExperimentV2?

        public var appStoreVersionExperimentTreatmentLocalizations: AppStoreVersionExperimentTreatmentLocalizations?

        public init(
            appStoreVersionExperiment: AppStoreVersionExperiment? = nil,
            appStoreVersionExperimentV2: AppStoreVersionExperimentV2? = nil,
            appStoreVersionExperimentTreatmentLocalizations: AppStoreVersionExperimentTreatmentLocalizations? = nil
        ) {
            self.appStoreVersionExperiment = appStoreVersionExperiment
            self.appStoreVersionExperimentV2 = appStoreVersionExperimentV2
            self.appStoreVersionExperimentTreatmentLocalizations = appStoreVersionExperimentTreatmentLocalizations
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersionExperiment
            case appStoreVersionExperimentV2
            case appStoreVersionExperimentTreatmentLocalizations
        }
    }
}

extension AppStoreVersionExperimentTreatment.Relationships {
    public struct AppStoreVersionExperiment: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperimentV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperimentTreatmentLocalizations: Hashable, Codable, Sendable {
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

extension AppStoreVersionExperimentTreatment.Relationships.AppStoreVersionExperiment {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperiments,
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

extension AppStoreVersionExperimentTreatment.Relationships.AppStoreVersionExperiment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension AppStoreVersionExperimentTreatment.Relationships.AppStoreVersionExperimentV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperiments

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperiments,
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

extension AppStoreVersionExperimentTreatment.Relationships.AppStoreVersionExperimentV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension AppStoreVersionExperimentTreatment.Relationships.AppStoreVersionExperimentTreatmentLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatmentLocalizations

        public var id: String

        public init(
            type: `Type` = .appStoreVersionExperimentTreatmentLocalizations,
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

extension AppStoreVersionExperimentTreatment.Relationships.AppStoreVersionExperimentTreatmentLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}
