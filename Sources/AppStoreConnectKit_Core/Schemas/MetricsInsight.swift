import Foundation

public struct MetricsInsight: Hashable, Codable, Sendable {
    public var metricCategory: MetricCategory?

    public var latestVersion: String?

    public var metric: String?

    public var summaryString: String?

    public var referenceVersions: String?

    public var maxLatestVersionValue: Double?

    public var subSystemLabel: String?

    public var highImpact: Bool?

    public var populations: [Populations]?

    public init(
        metricCategory: MetricCategory? = nil,
        latestVersion: String? = nil,
        metric: String? = nil,
        summaryString: String? = nil,
        referenceVersions: String? = nil,
        maxLatestVersionValue: Double? = nil,
        subSystemLabel: String? = nil,
        highImpact: Bool? = nil,
        populations: [Populations]? = nil
    ) {
        self.metricCategory = metricCategory
        self.latestVersion = latestVersion
        self.metric = metric
        self.summaryString = summaryString
        self.referenceVersions = referenceVersions
        self.maxLatestVersionValue = maxLatestVersionValue
        self.subSystemLabel = subSystemLabel
        self.highImpact = highImpact
        self.populations = populations
    }

    private enum CodingKeys: String, CodingKey {
        case metricCategory
        case latestVersion
        case metric
        case summaryString
        case referenceVersions
        case maxLatestVersionValue
        case subSystemLabel
        case highImpact
        case populations
    }
}

extension MetricsInsight {
    public struct Populations: Hashable, Codable, Sendable {
        public var deltaPercentage: Double?

        public var percentile: String?

        public var summaryString: String?

        public var referenceAverageValue: Double?

        public var latestVersionValue: Double?

        public var device: String?

        public init(
            deltaPercentage: Double? = nil,
            percentile: String? = nil,
            summaryString: String? = nil,
            referenceAverageValue: Double? = nil,
            latestVersionValue: Double? = nil,
            device: String? = nil
        ) {
            self.deltaPercentage = deltaPercentage
            self.percentile = percentile
            self.summaryString = summaryString
            self.referenceAverageValue = referenceAverageValue
            self.latestVersionValue = latestVersionValue
            self.device = device
        }

        private enum CodingKeys: String, CodingKey {
            case deltaPercentage
            case percentile
            case summaryString
            case referenceAverageValue
            case latestVersionValue
            case device
        }
    }
}
