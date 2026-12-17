import Foundation

public struct diagnosticLogs: Hashable, Codable, Sendable {
    public var productData: [ProductData]?

    public var version: String?

    public init(
        productData: [ProductData]? = nil,
        version: String? = nil
    ) {
        self.productData = productData
        self.version = version
    }

    private enum CodingKeys: String, CodingKey {
        case productData
        case version
    }
}

extension diagnosticLogs {
    public struct ProductData: Hashable, Codable, Sendable {
        public var signatureId: String?

        public var diagnosticInsights: [DiagnosticInsights]?

        public var diagnosticLogs: [DiagnosticLogs]?

        public init(
            signatureId: String? = nil,
            diagnosticInsights: [DiagnosticInsights]? = nil,
            diagnosticLogs: [DiagnosticLogs]? = nil
        ) {
            self.signatureId = signatureId
            self.diagnosticInsights = diagnosticInsights
            self.diagnosticLogs = diagnosticLogs
        }

        private enum CodingKeys: String, CodingKey {
            case signatureId
            case diagnosticInsights
            case diagnosticLogs
        }
    }
}

extension diagnosticLogs.ProductData {
    public struct DiagnosticInsights: Hashable, Codable, Sendable {
        public var insightsURL: String?

        public var insightsCategory: String?

        public var insightsString: String?

        public init(
            insightsURL: String? = nil,
            insightsCategory: String? = nil,
            insightsString: String? = nil
        ) {
            self.insightsURL = insightsURL
            self.insightsCategory = insightsCategory
            self.insightsString = insightsString
        }

        private enum CodingKeys: String, CodingKey {
            case insightsURL
            case insightsCategory
            case insightsString
        }
    }

    public struct DiagnosticLogs: Hashable, Codable, Sendable {
        public var callStackTree: [CallStackTree]?

        public var diagnosticMetaData: DiagnosticMetaData?

        public init(
            callStackTree: [CallStackTree]? = nil,
            diagnosticMetaData: DiagnosticMetaData? = nil
        ) {
            self.callStackTree = callStackTree
            self.diagnosticMetaData = diagnosticMetaData
        }

        private enum CodingKeys: String, CodingKey {
            case callStackTree
            case diagnosticMetaData
        }
    }
}

extension diagnosticLogs.ProductData.DiagnosticLogs {
    public struct CallStackTree: Hashable, Codable, Sendable {
        public var callStackPerThread: Bool?

        public var callStacks: [CallStacks]?

        public init(
            callStackPerThread: Bool? = nil,
            callStacks: [CallStacks]? = nil
        ) {
            self.callStackPerThread = callStackPerThread
            self.callStacks = callStacks
        }

        private enum CodingKeys: String, CodingKey {
            case callStackPerThread
            case callStacks
        }
    }

    public struct DiagnosticMetaData: Hashable, Codable, Sendable {
        public var bundleId: String?

        public var event: String?

        public var osVersion: String?

        public var appVersion: String?

        public var writesCaused: String?

        public var deviceType: String?

        public var platformArchitecture: String?

        public var eventDetail: String?

        public var buildVersion: String?

        public init(
            bundleId: String? = nil,
            event: String? = nil,
            osVersion: String? = nil,
            appVersion: String? = nil,
            writesCaused: String? = nil,
            deviceType: String? = nil,
            platformArchitecture: String? = nil,
            eventDetail: String? = nil,
            buildVersion: String? = nil
        ) {
            self.bundleId = bundleId
            self.event = event
            self.osVersion = osVersion
            self.appVersion = appVersion
            self.writesCaused = writesCaused
            self.deviceType = deviceType
            self.platformArchitecture = platformArchitecture
            self.eventDetail = eventDetail
            self.buildVersion = buildVersion
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
            case event
            case osVersion
            case appVersion
            case writesCaused
            case deviceType
            case platformArchitecture
            case eventDetail
            case buildVersion
        }
    }
}

extension diagnosticLogs.ProductData.DiagnosticLogs.CallStackTree {
    public struct CallStacks: Hashable, Codable, Sendable {
        public var callStackRootFrames: [DiagnosticLogCallStackNode]?

        public init(callStackRootFrames: [DiagnosticLogCallStackNode]? = nil) {
            self.callStackRootFrames = callStackRootFrames
        }

        private enum CodingKeys: String, CodingKey {
            case callStackRootFrames
        }
    }
}
