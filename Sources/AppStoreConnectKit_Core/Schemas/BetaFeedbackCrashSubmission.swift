import Foundation

public struct BetaFeedbackCrashSubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .betaFeedbackCrashSubmissions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaFeedbackCrashSubmissions,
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

extension BetaFeedbackCrashSubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaFeedbackCrashSubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var createdDate: String?

        public var comment: String?

        public var email: String?

        public var deviceModel: String?

        public var osVersion: String?

        public var locale: String?

        public var timeZone: String?

        public var architecture: String?

        public var connectionType: DeviceConnectionType?

        public var pairedAppleWatch: String?

        public var appUptimeInMilliseconds: Int?

        public var diskBytesAvailable: Int?

        public var diskBytesTotal: Int?

        public var batteryPercentage: Int?

        public var screenWidthInPoints: Int?

        public var screenHeightInPoints: Int?

        public var appPlatform: Platform?

        public var devicePlatform: Platform?

        public var deviceFamily: DeviceFamily?

        public var buildBundleId: String?

        public init(
            createdDate: String? = nil,
            comment: String? = nil,
            email: String? = nil,
            deviceModel: String? = nil,
            osVersion: String? = nil,
            locale: String? = nil,
            timeZone: String? = nil,
            architecture: String? = nil,
            connectionType: DeviceConnectionType? = nil,
            pairedAppleWatch: String? = nil,
            appUptimeInMilliseconds: Int? = nil,
            diskBytesAvailable: Int? = nil,
            diskBytesTotal: Int? = nil,
            batteryPercentage: Int? = nil,
            screenWidthInPoints: Int? = nil,
            screenHeightInPoints: Int? = nil,
            appPlatform: Platform? = nil,
            devicePlatform: Platform? = nil,
            deviceFamily: DeviceFamily? = nil,
            buildBundleId: String? = nil
        ) {
            self.createdDate = createdDate
            self.comment = comment
            self.email = email
            self.deviceModel = deviceModel
            self.osVersion = osVersion
            self.locale = locale
            self.timeZone = timeZone
            self.architecture = architecture
            self.connectionType = connectionType
            self.pairedAppleWatch = pairedAppleWatch
            self.appUptimeInMilliseconds = appUptimeInMilliseconds
            self.diskBytesAvailable = diskBytesAvailable
            self.diskBytesTotal = diskBytesTotal
            self.batteryPercentage = batteryPercentage
            self.screenWidthInPoints = screenWidthInPoints
            self.screenHeightInPoints = screenHeightInPoints
            self.appPlatform = appPlatform
            self.devicePlatform = devicePlatform
            self.deviceFamily = deviceFamily
            self.buildBundleId = buildBundleId
        }

        private enum CodingKeys: String, CodingKey {
            case createdDate
            case comment
            case email
            case deviceModel
            case osVersion
            case locale
            case timeZone
            case architecture
            case connectionType
            case pairedAppleWatch
            case appUptimeInMilliseconds
            case diskBytesAvailable
            case diskBytesTotal
            case batteryPercentage
            case screenWidthInPoints
            case screenHeightInPoints
            case appPlatform
            case devicePlatform
            case deviceFamily
            case buildBundleId
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var crashLog: CrashLog?

        public var build: Build?

        public var tester: Tester?

        public init(
            crashLog: CrashLog? = nil,
            build: Build? = nil,
            tester: Tester? = nil
        ) {
            self.crashLog = crashLog
            self.build = build
            self.tester = tester
        }

        private enum CodingKeys: String, CodingKey {
            case crashLog
            case build
            case tester
        }
    }
}

extension BetaFeedbackCrashSubmission.Relationships {
    public struct CrashLog: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct Build: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Tester: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaFeedbackCrashSubmission.Relationships.Build {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension BetaFeedbackCrashSubmission.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension BetaFeedbackCrashSubmission.Relationships.Tester {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaTesters

        public var id: String

        public init(
            type: `Type` = .betaTesters,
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

extension BetaFeedbackCrashSubmission.Relationships.Tester.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }
}
