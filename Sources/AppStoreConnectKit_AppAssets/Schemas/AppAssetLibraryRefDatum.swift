import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryRefDatum: Hashable, Codable, Sendable {
    public var type: `Type` = .appAssetLibraryRefData

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAssetLibraryRefData,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension AppAssetLibraryRefDatum {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryRefData
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var features: [Features]?

        public var placementProfileGroups: [PlacementProfileGroups]?

        public var imageSpecs: [ImageSpecs]?

        public var videoSpecs: [VideoSpecs]?

        public var placementTypes: [PlacementTypes]?

        public var displayClasses: [DisplayClasses]?

        public init(
            features: [Features]? = nil,
            placementProfileGroups: [PlacementProfileGroups]? = nil,
            imageSpecs: [ImageSpecs]? = nil,
            videoSpecs: [VideoSpecs]? = nil,
            placementTypes: [PlacementTypes]? = nil,
            displayClasses: [DisplayClasses]? = nil
        ) {
            self.features = features
            self.placementProfileGroups = placementProfileGroups
            self.imageSpecs = imageSpecs
            self.videoSpecs = videoSpecs
            self.placementTypes = placementTypes
            self.displayClasses = displayClasses
        }

        private enum CodingKeys: String, CodingKey {
            case features
            case placementProfileGroups
            case imageSpecs
            case videoSpecs
            case placementTypes
            case displayClasses
        }
    }
}

extension AppAssetLibraryRefDatum.Attributes {
    public struct Features: Hashable, Codable, Sendable {
        public var featureId: AppAssetLibraryFeature?

        public var placementPolicies: [PlacementPolicies]?

        public init(
            featureId: AppAssetLibraryFeature? = nil,
            placementPolicies: [PlacementPolicies]? = nil
        ) {
            self.featureId = featureId
            self.placementPolicies = placementPolicies
        }

        private enum CodingKeys: String, CodingKey {
            case featureId
            case placementPolicies
        }
    }

    public struct PlacementProfileGroups: Hashable, Codable, Sendable {
        public var placementProfileGroupId: String?

        public var platform: AppAssetLibraryPlacementPlatform?

        public var displayClassId: AppAssetLibraryDisplayClass?

        public init(
            placementProfileGroupId: String? = nil,
            platform: AppAssetLibraryPlacementPlatform? = nil,
            displayClassId: AppAssetLibraryDisplayClass? = nil
        ) {
            self.placementProfileGroupId = placementProfileGroupId
            self.platform = platform
            self.displayClassId = displayClassId
        }

        private enum CodingKeys: String, CodingKey {
            case placementProfileGroupId
            case platform
            case displayClassId
        }
    }

    public struct ImageSpecs: Hashable, Codable, Sendable {
        public var specId: String?

        public var shortName: String?

        public var dimensions: Dimensions?

        public var aspectRatio: String?

        public var compatiblePlacementTypes: [AppAssetLibraryPlacementType]?

        public var alphaAllowed: Bool?

        public var fileExtensions: [String]?

        public var maxFileSize: Int?

        public var mimeTypes: [String]?

        public var universalAsset: Bool?

        public init(
            specId: String? = nil,
            shortName: String? = nil,
            dimensions: Dimensions? = nil,
            aspectRatio: String? = nil,
            compatiblePlacementTypes: [AppAssetLibraryPlacementType]? = nil,
            alphaAllowed: Bool? = nil,
            fileExtensions: [String]? = nil,
            maxFileSize: Int? = nil,
            mimeTypes: [String]? = nil,
            universalAsset: Bool? = nil
        ) {
            self.specId = specId
            self.shortName = shortName
            self.dimensions = dimensions
            self.aspectRatio = aspectRatio
            self.compatiblePlacementTypes = compatiblePlacementTypes
            self.alphaAllowed = alphaAllowed
            self.fileExtensions = fileExtensions
            self.maxFileSize = maxFileSize
            self.mimeTypes = mimeTypes
            self.universalAsset = universalAsset
        }

        private enum CodingKeys: String, CodingKey {
            case specId
            case shortName
            case dimensions
            case aspectRatio
            case compatiblePlacementTypes
            case alphaAllowed
            case fileExtensions
            case maxFileSize
            case mimeTypes
            case universalAsset
        }
    }

    public struct VideoSpecs: Hashable, Codable, Sendable {
        public var specId: String?

        public var shortName: String?

        public var dimensions: Dimensions?

        public var aspectRatio: String?

        public var compatiblePlacementTypes: [AppAssetLibraryPlacementType]?

        public var frameRates: [FrameRates]?

        public var duration: Duration?

        public var audioRequired: Bool?

        public var fileExtensions: [String]?

        public var maxFileSize: Int?

        public var mimeTypes: [String]?

        public var universalAsset: Bool?

        public init(
            specId: String? = nil,
            shortName: String? = nil,
            dimensions: Dimensions? = nil,
            aspectRatio: String? = nil,
            compatiblePlacementTypes: [AppAssetLibraryPlacementType]? = nil,
            frameRates: [FrameRates]? = nil,
            duration: Duration? = nil,
            audioRequired: Bool? = nil,
            fileExtensions: [String]? = nil,
            maxFileSize: Int? = nil,
            mimeTypes: [String]? = nil,
            universalAsset: Bool? = nil
        ) {
            self.specId = specId
            self.shortName = shortName
            self.dimensions = dimensions
            self.aspectRatio = aspectRatio
            self.compatiblePlacementTypes = compatiblePlacementTypes
            self.frameRates = frameRates
            self.duration = duration
            self.audioRequired = audioRequired
            self.fileExtensions = fileExtensions
            self.maxFileSize = maxFileSize
            self.mimeTypes = mimeTypes
            self.universalAsset = universalAsset
        }

        private enum CodingKeys: String, CodingKey {
            case specId
            case shortName
            case dimensions
            case aspectRatio
            case compatiblePlacementTypes
            case frameRates
            case duration
            case audioRequired
            case fileExtensions
            case maxFileSize
            case mimeTypes
            case universalAsset
        }
    }

    public struct PlacementTypes: Hashable, Codable, Sendable {
        public var placementTypeId: AppAssetLibraryPlacementType?

        public var acceptsAssetCategories: [AppAssetLibraryAssetCategory]?

        public var specMappings: [SpecMappings]?

        public init(
            placementTypeId: AppAssetLibraryPlacementType? = nil,
            acceptsAssetCategories: [AppAssetLibraryAssetCategory]? = nil,
            specMappings: [SpecMappings]? = nil
        ) {
            self.placementTypeId = placementTypeId
            self.acceptsAssetCategories = acceptsAssetCategories
            self.specMappings = specMappings
        }

        private enum CodingKeys: String, CodingKey {
            case placementTypeId
            case acceptsAssetCategories
            case specMappings
        }
    }

    public struct DisplayClasses: Hashable, Codable, Sendable {
        public var displayClassId: AppAssetLibraryDisplayClass?

        public var deviceFamily: DeviceFamily?

        public var screenDimensions: [String]?

        public init(
            displayClassId: AppAssetLibraryDisplayClass? = nil,
            deviceFamily: DeviceFamily? = nil,
            screenDimensions: [String]? = nil
        ) {
            self.displayClassId = displayClassId
            self.deviceFamily = deviceFamily
            self.screenDimensions = screenDimensions
        }

        private enum CodingKeys: String, CodingKey {
            case displayClassId
            case deviceFamily
            case screenDimensions
        }
    }
}

extension AppAssetLibraryRefDatum.Attributes.Features {
    public struct PlacementPolicies: Hashable, Codable, Sendable {
        public var placementType: AppAssetLibraryPlacementType?

        public var groupLimits: [GroupLimits]?

        public init(
            placementType: AppAssetLibraryPlacementType? = nil,
            groupLimits: [GroupLimits]? = nil
        ) {
            self.placementType = placementType
            self.groupLimits = groupLimits
        }

        private enum CodingKeys: String, CodingKey {
            case placementType
            case groupLimits
        }
    }
}

extension AppAssetLibraryRefDatum.Attributes.Features.PlacementPolicies {
    public struct GroupLimits: Hashable, Codable, Sendable {
        public var groupIds: [String]?

        public var maxCount: Int?

        public init(
            groupIds: [String]? = nil,
            maxCount: Int? = nil
        ) {
            self.groupIds = groupIds
            self.maxCount = maxCount
        }

        private enum CodingKeys: String, CodingKey {
            case groupIds
            case maxCount
        }
    }
}

extension AppAssetLibraryRefDatum.Attributes.ImageSpecs {
    public struct Dimensions: Hashable, Codable, Sendable {
        public var minWidth: Int?

        public var maxWidth: Int?

        public var minHeight: Int?

        public var maxHeight: Int?

        public init(
            minWidth: Int? = nil,
            maxWidth: Int? = nil,
            minHeight: Int? = nil,
            maxHeight: Int? = nil
        ) {
            self.minWidth = minWidth
            self.maxWidth = maxWidth
            self.minHeight = minHeight
            self.maxHeight = maxHeight
        }

        private enum CodingKeys: String, CodingKey {
            case minWidth
            case maxWidth
            case minHeight
            case maxHeight
        }
    }
}

extension AppAssetLibraryRefDatum.Attributes.VideoSpecs {
    public struct Dimensions: Hashable, Codable, Sendable {
        public var minWidth: Int?

        public var maxWidth: Int?

        public var minHeight: Int?

        public var maxHeight: Int?

        public init(
            minWidth: Int? = nil,
            maxWidth: Int? = nil,
            minHeight: Int? = nil,
            maxHeight: Int? = nil
        ) {
            self.minWidth = minWidth
            self.maxWidth = maxWidth
            self.minHeight = minHeight
            self.maxHeight = maxHeight
        }

        private enum CodingKeys: String, CodingKey {
            case minWidth
            case maxWidth
            case minHeight
            case maxHeight
        }
    }

    public struct FrameRates: Hashable, Codable, Sendable {
        public var minFps: Int?

        public var maxFps: Int?

        public init(
            minFps: Int? = nil,
            maxFps: Int? = nil
        ) {
            self.minFps = minFps
            self.maxFps = maxFps
        }

        private enum CodingKeys: String, CodingKey {
            case minFps
            case maxFps
        }
    }

    public struct Duration: Hashable, Codable, Sendable {
        public var min: String?

        public var max: String?

        public init(
            min: String? = nil,
            max: String? = nil
        ) {
            self.min = min
            self.max = max
        }

        private enum CodingKeys: String, CodingKey {
            case min
            case max
        }
    }
}

extension AppAssetLibraryRefDatum.Attributes.PlacementTypes {
    public struct SpecMappings: Hashable, Codable, Sendable {
        public var placementGroupId: String?

        public var specs: [String]?

        public init(
            placementGroupId: String? = nil,
            specs: [String]? = nil
        ) {
            self.placementGroupId = placementGroupId
            self.specs = specs
        }

        private enum CodingKeys: String, CodingKey {
            case placementGroupId
            case specs
        }
    }
}
