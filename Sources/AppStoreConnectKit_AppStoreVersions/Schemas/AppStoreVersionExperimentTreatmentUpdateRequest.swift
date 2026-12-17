import Foundation

public struct AppStoreVersionExperimentTreatmentUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionExperimentTreatmentUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionExperimentTreatments

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appStoreVersionExperimentTreatments,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension AppStoreVersionExperimentTreatmentUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var appIconName: String?

        public init(
            name: String? = nil,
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
}
