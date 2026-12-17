import Foundation

public struct AppStoreVersionExperimentTreatmentCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionExperimentTreatmentCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatments

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .appStoreVersionExperimentTreatments,
            attributes: Attributes,
            relationships: Relationships? = nil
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

extension AppStoreVersionExperimentTreatmentCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var appIconName: String?

        public init(
            name: String,
            appIconName: String? = nil
        ) {
            self.name = name
            self.appIconName = appIconName
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case appIconName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersionExperiment: AppStoreVersionExperiment?

        public var appStoreVersionExperimentV2: AppStoreVersionExperimentV2?

        public init(
            appStoreVersionExperiment: AppStoreVersionExperiment? = nil,
            appStoreVersionExperimentV2: AppStoreVersionExperimentV2? = nil
        ) {
            self.appStoreVersionExperiment = appStoreVersionExperiment
            self.appStoreVersionExperimentV2 = appStoreVersionExperimentV2
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersionExperiment
            case appStoreVersionExperimentV2
        }
    }
}

extension AppStoreVersionExperimentTreatmentCreateRequest.DataValue.Relationships {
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
}

extension AppStoreVersionExperimentTreatmentCreateRequest.DataValue.Relationships.AppStoreVersionExperiment {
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

extension AppStoreVersionExperimentTreatmentCreateRequest.DataValue.Relationships.AppStoreVersionExperiment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}

extension AppStoreVersionExperimentTreatmentCreateRequest.DataValue.Relationships.AppStoreVersionExperimentV2 {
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

extension AppStoreVersionExperimentTreatmentCreateRequest.DataValue.Relationships.AppStoreVersionExperimentV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperiments
    }
}
