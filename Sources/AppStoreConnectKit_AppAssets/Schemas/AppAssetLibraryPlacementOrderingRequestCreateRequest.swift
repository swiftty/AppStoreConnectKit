import Foundation

public struct AppAssetLibraryPlacementOrderingRequestCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppAssetLibraryPlacementOrderingRequestCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacementOrderingRequests

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .appAssetLibraryPlacementOrderingRequests,
            attributes: Attributes? = nil,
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

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacementOrderingRequests
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var placementGroup: String?

        public init(placementGroup: String? = nil) {
            self.placementGroup = placementGroup
        }

        private enum CodingKeys: String, CodingKey {
            case placementGroup
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var orderedPlacements: OrderedPlacements?

        public var appStoreVersionLocalization: AppStoreVersionLocalization?

        public var appCustomProductPageLocalization: AppCustomProductPageLocalization?

        public var appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization?

        public init(
            orderedPlacements: OrderedPlacements? = nil,
            appStoreVersionLocalization: AppStoreVersionLocalization? = nil,
            appCustomProductPageLocalization: AppCustomProductPageLocalization? = nil,
            appStoreVersionExperimentTreatmentLocalization: AppStoreVersionExperimentTreatmentLocalization? = nil
        ) {
            self.orderedPlacements = orderedPlacements
            self.appStoreVersionLocalization = appStoreVersionLocalization
            self.appCustomProductPageLocalization = appCustomProductPageLocalization
            self.appStoreVersionExperimentTreatmentLocalization = appStoreVersionExperimentTreatmentLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case orderedPlacements
            case appStoreVersionLocalization
            case appCustomProductPageLocalization
            case appStoreVersionExperimentTreatmentLocalization
        }
    }
}

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships {
    public struct OrderedPlacements: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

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

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.OrderedPlacements {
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

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.OrderedPlacements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.AppStoreVersionLocalization {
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

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.AppStoreVersionLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionLocalizations
    }
}

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.AppCustomProductPageLocalization {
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

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.AppCustomProductPageLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatmentLocalization {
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

extension AppAssetLibraryPlacementOrderingRequestCreateRequest.DataValue.Relationships.AppStoreVersionExperimentTreatmentLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalizations
    }
}
