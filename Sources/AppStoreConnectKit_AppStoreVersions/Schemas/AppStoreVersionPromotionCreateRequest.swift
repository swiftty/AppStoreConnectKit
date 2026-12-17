import Foundation

public struct AppStoreVersionPromotionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionPromotionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionPromotions

        public var relationships: Relationships

        public init(
            type: `Type` = .appStoreVersionPromotions,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension AppStoreVersionPromotionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionPromotions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersion: AppStoreVersion

        public var appStoreVersionExperimentTreatment: AppStoreVersionExperimentTreatment

        public init(
            appStoreVersion: AppStoreVersion,
            appStoreVersionExperimentTreatment: AppStoreVersionExperimentTreatment
        ) {
            self.appStoreVersion = appStoreVersion
            self.appStoreVersionExperimentTreatment = appStoreVersionExperimentTreatment
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersion
            case appStoreVersionExperimentTreatment
        }
    }
}

extension AppStoreVersionPromotionCreateRequest.DataValue.Relationships {
    public struct AppStoreVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperimentTreatment: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppStoreVersionPromotionCreateRequest.DataValue.Relationships.AppStoreVersion {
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

extension AppStoreVersionPromotionCreateRequest.DataValue.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppStoreVersionPromotionCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatment {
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

extension AppStoreVersionPromotionCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatment.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }
}
