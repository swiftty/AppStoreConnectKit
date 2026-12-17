import Foundation
import AppStoreConnectKit_Core

public struct xcodeOverview: Hashable, Codable, Sendable {
    public var version: String?

    public var appMetadata: AppMetadata?

    public var insights: Insights?

    public var categories: [Categories]?

    public var signatures: Signatures?

    public var telemetryIdentifier: String?

    public init(
        version: String? = nil,
        appMetadata: AppMetadata? = nil,
        insights: Insights? = nil,
        categories: [Categories]? = nil,
        signatures: Signatures? = nil,
        telemetryIdentifier: String? = nil
    ) {
        self.version = version
        self.appMetadata = appMetadata
        self.insights = insights
        self.categories = categories
        self.signatures = signatures
        self.telemetryIdentifier = telemetryIdentifier
    }

    private enum CodingKeys: String, CodingKey {
        case version
        case appMetadata
        case insights
        case categories
        case signatures
        case telemetryIdentifier
    }
}

extension xcodeOverview {
    public struct AppMetadata: Hashable, Codable, Sendable {
        public var bundleId: String?

        public var appId: String?

        public var latestVersion: String?

        public var platform: String?

        public init(
            bundleId: String? = nil,
            appId: String? = nil,
            latestVersion: String? = nil,
            platform: String? = nil
        ) {
            self.bundleId = bundleId
            self.appId = appId
            self.latestVersion = latestVersion
            self.platform = platform
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
            case appId
            case latestVersion
            case platform
        }
    }

    public struct Insights: Hashable, Codable, Sendable {
        public var regressions: [MetricsInsight]?

        public var trendingUp: [MetricsInsight]?

        public init(
            regressions: [MetricsInsight]? = nil,
            trendingUp: [MetricsInsight]? = nil
        ) {
            self.regressions = regressions
            self.trendingUp = trendingUp
        }

        private enum CodingKeys: String, CodingKey {
            case regressions
            case trendingUp
        }
    }

    public struct Categories: Hashable, Codable, Sendable {
        public var identifier: String?

        public var displayName: String?

        public var sections: [Sections]?

        public init(
            identifier: String? = nil,
            displayName: String? = nil,
            sections: [Sections]? = nil
        ) {
            self.identifier = identifier
            self.displayName = displayName
            self.sections = sections
        }

        private enum CodingKeys: String, CodingKey {
            case identifier
            case displayName
            case sections
        }
    }

    public struct Signatures: Hashable, Codable, Sendable {
        public var topHangPoint: [PerformanceSignature]?

        public var topLaunchPoint: [PerformanceSignature]?

        public var topDiskWritePoint: [PerformanceSignature]?

        public init(
            topHangPoint: [PerformanceSignature]? = nil,
            topLaunchPoint: [PerformanceSignature]? = nil,
            topDiskWritePoint: [PerformanceSignature]? = nil
        ) {
            self.topHangPoint = topHangPoint
            self.topLaunchPoint = topLaunchPoint
            self.topDiskWritePoint = topDiskWritePoint
        }

        private enum CodingKeys: String, CodingKey {
            case topHangPoint
            case topLaunchPoint
            case topDiskWritePoint
        }
    }
}

extension xcodeOverview.Categories {
    public struct Sections: Hashable, Codable, Sendable {
        public var identifier: String?

        public var displayName: String?

        public var relevanceScore: Double?

        public var sortOrder: Int?

        public var unit: Unit?

        public var datasets: [Datasets]?

        public init(
            identifier: String? = nil,
            displayName: String? = nil,
            relevanceScore: Double? = nil,
            sortOrder: Int? = nil,
            unit: Unit? = nil,
            datasets: [Datasets]? = nil
        ) {
            self.identifier = identifier
            self.displayName = displayName
            self.relevanceScore = relevanceScore
            self.sortOrder = sortOrder
            self.unit = unit
            self.datasets = datasets
        }

        private enum CodingKeys: String, CodingKey {
            case identifier
            case displayName
            case relevanceScore
            case sortOrder
            case unit
            case datasets
        }
    }
}

extension xcodeOverview.Categories.Sections {
    public struct Unit: Hashable, Codable, Sendable {
        public var identifier: String?

        public var displayName: String?

        public init(
            identifier: String? = nil,
            displayName: String? = nil
        ) {
            self.identifier = identifier
            self.displayName = displayName
        }

        private enum CodingKeys: String, CodingKey {
            case identifier
            case displayName
        }
    }

    public struct Datasets: Hashable, Codable, Sendable {
        public var filterCriteria: FilterCriteria?

        public var points: [Points]?

        public var recommendedMetricGoal: RecommendedMetricGoal?

        public init(
            filterCriteria: FilterCriteria? = nil,
            points: [Points]? = nil,
            recommendedMetricGoal: RecommendedMetricGoal? = nil
        ) {
            self.filterCriteria = filterCriteria
            self.points = points
            self.recommendedMetricGoal = recommendedMetricGoal
        }

        private enum CodingKeys: String, CodingKey {
            case filterCriteria
            case points
            case recommendedMetricGoal
        }
    }
}

extension xcodeOverview.Categories.Sections.Datasets {
    public struct FilterCriteria: Hashable, Codable, Sendable {
        public var percentile: String?

        public var device: String?

        public var deviceMarketingName: String?

        public init(
            percentile: String? = nil,
            device: String? = nil,
            deviceMarketingName: String? = nil
        ) {
            self.percentile = percentile
            self.device = device
            self.deviceMarketingName = deviceMarketingName
        }

        private enum CodingKeys: String, CodingKey {
            case percentile
            case device
            case deviceMarketingName
        }
    }

    public struct Points: Hashable, Codable, Sendable {
        public var version: String?

        public var value: Double?

        public var errorMargin: Double?

        public var percentageBreakdown: PercentageBreakdown?

        public init(
            version: String? = nil,
            value: Double? = nil,
            errorMargin: Double? = nil,
            percentageBreakdown: PercentageBreakdown? = nil
        ) {
            self.version = version
            self.value = value
            self.errorMargin = errorMargin
            self.percentageBreakdown = percentageBreakdown
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case value
            case errorMargin
            case percentageBreakdown
        }
    }

    public struct RecommendedMetricGoal: Hashable, Codable, Sendable {
        public var value: Double?

        public var detail: String?

        public init(
            value: Double? = nil,
            detail: String? = nil
        ) {
            self.value = value
            self.detail = detail
        }

        private enum CodingKeys: String, CodingKey {
            case value
            case detail
        }
    }
}

extension xcodeOverview.Categories.Sections.Datasets.Points {
    public struct PercentageBreakdown: Hashable, Codable, Sendable {
        public var value: Double?

        public var subSystemLabel: String?

        public init(
            value: Double? = nil,
            subSystemLabel: String? = nil
        ) {
            self.value = value
            self.subSystemLabel = subSystemLabel
        }

        private enum CodingKeys: String, CodingKey {
            case value
            case subSystemLabel
        }
    }
}
