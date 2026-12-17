import Foundation

public struct xcodeMetrics: Hashable, Codable, Sendable {
    public var version: String?

    public var insights: Insights?

    public var productData: [ProductData]?

    public init(
        version: String? = nil,
        insights: Insights? = nil,
        productData: [ProductData]? = nil
    ) {
        self.version = version
        self.insights = insights
        self.productData = productData
    }

    private enum CodingKeys: String, CodingKey {
        case version
        case insights
        case productData
    }
}

extension xcodeMetrics {
    public struct Insights: Hashable, Codable, Sendable {
        public var trendingUp: [MetricsInsight]?

        public var regressions: [MetricsInsight]?

        public init(
            trendingUp: [MetricsInsight]? = nil,
            regressions: [MetricsInsight]? = nil
        ) {
            self.trendingUp = trendingUp
            self.regressions = regressions
        }

        private enum CodingKeys: String, CodingKey {
            case trendingUp
            case regressions
        }
    }

    public struct ProductData: Hashable, Codable, Sendable {
        public var platform: String?

        public var metricCategories: [MetricCategories]?

        public init(
            platform: String? = nil,
            metricCategories: [MetricCategories]? = nil
        ) {
            self.platform = platform
            self.metricCategories = metricCategories
        }

        private enum CodingKeys: String, CodingKey {
            case platform
            case metricCategories
        }
    }
}

extension xcodeMetrics.ProductData {
    public struct MetricCategories: Hashable, Codable, Sendable {
        public var identifier: MetricCategory?

        public var metrics: [Metrics]?

        public init(
            identifier: MetricCategory? = nil,
            metrics: [Metrics]? = nil
        ) {
            self.identifier = identifier
            self.metrics = metrics
        }

        private enum CodingKeys: String, CodingKey {
            case identifier
            case metrics
        }
    }
}

extension xcodeMetrics.ProductData.MetricCategories {
    public struct Metrics: Hashable, Codable, Sendable {
        public var identifier: String?

        public var goalKeys: [GoalKeys]?

        public var unit: Unit?

        public var datasets: [Datasets]?

        public init(
            identifier: String? = nil,
            goalKeys: [GoalKeys]? = nil,
            unit: Unit? = nil,
            datasets: [Datasets]? = nil
        ) {
            self.identifier = identifier
            self.goalKeys = goalKeys
            self.unit = unit
            self.datasets = datasets
        }

        private enum CodingKeys: String, CodingKey {
            case identifier
            case goalKeys
            case unit
            case datasets
        }
    }
}

extension xcodeMetrics.ProductData.MetricCategories.Metrics {
    public struct GoalKeys: Hashable, Codable, Sendable {
        public var goalKey: String?

        public var lowerBound: Int?

        public var upperBound: Int?

        public init(
            goalKey: String? = nil,
            lowerBound: Int? = nil,
            upperBound: Int? = nil
        ) {
            self.goalKey = goalKey
            self.lowerBound = lowerBound
            self.upperBound = upperBound
        }

        private enum CodingKeys: String, CodingKey {
            case goalKey
            case lowerBound
            case upperBound
        }
    }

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

extension xcodeMetrics.ProductData.MetricCategories.Metrics.Datasets {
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

        public var goal: String?

        public init(
            version: String? = nil,
            value: Double? = nil,
            errorMargin: Double? = nil,
            percentageBreakdown: PercentageBreakdown? = nil,
            goal: String? = nil
        ) {
            self.version = version
            self.value = value
            self.errorMargin = errorMargin
            self.percentageBreakdown = percentageBreakdown
            self.goal = goal
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case value
            case errorMargin
            case percentageBreakdown
            case goal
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

extension xcodeMetrics.ProductData.MetricCategories.Metrics.Datasets.Points {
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
