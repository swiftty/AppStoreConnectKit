import Foundation

public struct AppStoreVersionExperimentTreatmentLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatmentLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appStoreVersionExperimentTreatmentLocalizations,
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

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public init(locale: String) {
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersionExperimentTreatment: AppStoreVersionExperimentTreatment

        public var placements: Placements?

        public init(
            appStoreVersionExperimentTreatment: AppStoreVersionExperimentTreatment,
            placements: Placements? = nil
        ) {
            self.appStoreVersionExperimentTreatment = appStoreVersionExperimentTreatment
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersionExperimentTreatment
            case placements
        }
    }
}

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest.DataValue.Relationships {
    public struct AppStoreVersionExperimentTreatment: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Placements: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatment {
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

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }
}

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest.DataValue.Relationships.Placements {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryPlacements,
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

extension AppStoreVersionExperimentTreatmentLocalizationCreateRequest.DataValue.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
