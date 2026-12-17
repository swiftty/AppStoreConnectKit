import Foundation

public struct BuildBundle: Hashable, Codable, Sendable {
    public var type: `Type` = .buildBundles

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildBundles,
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

extension BuildBundle {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBundles
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var bundleId: String?

        public var bundleType: BuildBundleType?

        public var sdkBuild: String?

        public var platformBuild: String?

        public var fileName: String?

        public var hasSirikit: Bool?

        public var hasOnDemandResources: Bool?

        public var hasPrerenderedIcon: Bool?

        public var usesLocationServices: Bool?

        public var isIosBuildMacAppStoreCompatible: Bool?

        public var includesSymbols: Bool?

        public var dSYMUrl: URL?

        public var supportedArchitectures: [String]?

        public var requiredCapabilities: [String]?

        public var deviceProtocols: [String]?

        public var locales: [String]?

        public var entitlements: [String: [String: String]]?

        public var baDownloadAllowance: Int?

        public var baMaxInstallSize: Int?

        public var minimumOsVersion: String?

        public init(
            bundleId: String? = nil,
            bundleType: BuildBundleType? = nil,
            sdkBuild: String? = nil,
            platformBuild: String? = nil,
            fileName: String? = nil,
            hasSirikit: Bool? = nil,
            hasOnDemandResources: Bool? = nil,
            hasPrerenderedIcon: Bool? = nil,
            usesLocationServices: Bool? = nil,
            isIosBuildMacAppStoreCompatible: Bool? = nil,
            includesSymbols: Bool? = nil,
            dSYMUrl: URL? = nil,
            supportedArchitectures: [String]? = nil,
            requiredCapabilities: [String]? = nil,
            deviceProtocols: [String]? = nil,
            locales: [String]? = nil,
            entitlements: [String: [String: String]]? = nil,
            baDownloadAllowance: Int? = nil,
            baMaxInstallSize: Int? = nil,
            minimumOsVersion: String? = nil
        ) {
            self.bundleId = bundleId
            self.bundleType = bundleType
            self.sdkBuild = sdkBuild
            self.platformBuild = platformBuild
            self.fileName = fileName
            self.hasSirikit = hasSirikit
            self.hasOnDemandResources = hasOnDemandResources
            self.hasPrerenderedIcon = hasPrerenderedIcon
            self.usesLocationServices = usesLocationServices
            self.isIosBuildMacAppStoreCompatible = isIosBuildMacAppStoreCompatible
            self.includesSymbols = includesSymbols
            self.dSYMUrl = dSYMUrl
            self.supportedArchitectures = supportedArchitectures
            self.requiredCapabilities = requiredCapabilities
            self.deviceProtocols = deviceProtocols
            self.locales = locales
            self.entitlements = entitlements
            self.baDownloadAllowance = baDownloadAllowance
            self.baMaxInstallSize = baMaxInstallSize
            self.minimumOsVersion = minimumOsVersion
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
            case bundleType
            case sdkBuild
            case platformBuild
            case fileName
            case hasSirikit
            case hasOnDemandResources
            case hasPrerenderedIcon
            case usesLocationServices
            case isIosBuildMacAppStoreCompatible
            case includesSymbols
            case dSYMUrl
            case supportedArchitectures
            case requiredCapabilities
            case deviceProtocols
            case locales
            case entitlements
            case baDownloadAllowance
            case baMaxInstallSize
            case minimumOsVersion
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClipDomainCacheStatus: AppClipDomainCacheStatus?

        public var appClipDomainDebugStatus: AppClipDomainDebugStatus?

        public var betaAppClipInvocations: BetaAppClipInvocations?

        public var buildBundleFileSizes: BuildBundleFileSizes?

        public init(
            appClipDomainCacheStatus: AppClipDomainCacheStatus? = nil,
            appClipDomainDebugStatus: AppClipDomainDebugStatus? = nil,
            betaAppClipInvocations: BetaAppClipInvocations? = nil,
            buildBundleFileSizes: BuildBundleFileSizes? = nil
        ) {
            self.appClipDomainCacheStatus = appClipDomainCacheStatus
            self.appClipDomainDebugStatus = appClipDomainDebugStatus
            self.betaAppClipInvocations = betaAppClipInvocations
            self.buildBundleFileSizes = buildBundleFileSizes
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDomainCacheStatus
            case appClipDomainDebugStatus
            case betaAppClipInvocations
            case buildBundleFileSizes
        }
    }
}

extension BuildBundle.Relationships {
    public struct AppClipDomainCacheStatus: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppClipDomainDebugStatus: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct BetaAppClipInvocations: Hashable, Codable, Sendable {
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

    public struct BuildBundleFileSizes: Hashable, Codable, Sendable {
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

extension BuildBundle.Relationships.AppClipDomainCacheStatus {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDomainStatuses

        public var id: String

        public init(
            type: `Type` = .appClipDomainStatuses,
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

extension BuildBundle.Relationships.AppClipDomainCacheStatus.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDomainStatuses
    }
}

extension BuildBundle.Relationships.AppClipDomainDebugStatus {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDomainStatuses

        public var id: String

        public init(
            type: `Type` = .appClipDomainStatuses,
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

extension BuildBundle.Relationships.AppClipDomainDebugStatus.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDomainStatuses
    }
}

extension BuildBundle.Relationships.BetaAppClipInvocations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocations

        public var id: String

        public init(
            type: `Type` = .betaAppClipInvocations,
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

extension BuildBundle.Relationships.BetaAppClipInvocations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocations
    }
}

extension BuildBundle.Relationships.BuildBundleFileSizes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildBundleFileSizes

        public var id: String

        public init(
            type: `Type` = .buildBundleFileSizes,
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

extension BuildBundle.Relationships.BuildBundleFileSizes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBundleFileSizes
    }
}
