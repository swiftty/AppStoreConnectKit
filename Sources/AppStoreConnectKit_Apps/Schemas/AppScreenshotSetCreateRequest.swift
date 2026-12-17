import Foundation
import AppStoreConnectKit_Core

public struct AppScreenshotSetCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppScreenshotSetCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appScreenshotSets

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .appScreenshotSets,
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

extension AppScreenshotSetCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appScreenshotSets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var screenshotDisplayType: ScreenshotDisplayType

        public init(screenshotDisplayType: ScreenshotDisplayType) {
            self.screenshotDisplayType = screenshotDisplayType
        }

        private enum CodingKeys: String, CodingKey {
            case screenshotDisplayType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appStoreVersionLocalization: AppStoreVersionLocalization?

        public var appCustomProductPageLocalization: AppCustomProductPageLocalization?

        public var appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization?

        public init(
            appStoreVersionLocalization: AppStoreVersionLocalization? = nil,
            appCustomProductPageLocalization: AppCustomProductPageLocalization? = nil,
            appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization? = nil
        ) {
            self.appStoreVersionLocalization = appStoreVersionLocalization
            self.appCustomProductPageLocalization = appCustomProductPageLocalization
            self.appStoreVersionExperimentTreatmentLocalization = appStoreVersionExperimentTreatmentLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreVersionLocalization
            case appCustomProductPageLocalization
            case appStoreVersionExperimentTreatmentLocalization
        }
    }
}

extension AppScreenshotSetCreateRequest.DataValue.Relationships {
    public struct AppStoreVersionLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionExperimentTreatmentLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppScreenshotSetCreateRequest.DataValue.Relationships.AppStoreVersionLocalization {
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

extension AppScreenshotSetCreateRequest.DataValue.Relationships.AppStoreVersionLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppScreenshotSetCreateRequest.DataValue.Relationships.AppCustomProductPageLocalization {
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

extension AppScreenshotSetCreateRequest.DataValue.Relationships.AppCustomProductPageLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}

extension AppScreenshotSetCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatmentLocalization {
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

extension AppScreenshotSetCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatmentLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}
