import Foundation

public struct WebhookEventType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var alternativeDistributionPackageAvailableUpdated: Self { Self(rawValue: "ALTERNATIVE_DISTRIBUTION_PACKAGE_AVAILABLE_UPDATED") }
    public static var alternativeDistributionPackageVersionCreated: Self { Self(rawValue: "ALTERNATIVE_DISTRIBUTION_PACKAGE_VERSION_CREATED") }
    public static var alternativeDistributionTerritoryAvailabilityUpdated: Self { Self(rawValue: "ALTERNATIVE_DISTRIBUTION_TERRITORY_AVAILABILITY_UPDATED") }
    public static var appStoreVersionAppVersionStateUpdated: Self { Self(rawValue: "APP_STORE_VERSION_APP_VERSION_STATE_UPDATED") }
    public static var backgroundAssetVersionAppStoreReleaseStateUpdated: Self { Self(rawValue: "BACKGROUND_ASSET_VERSION_APP_STORE_RELEASE_STATE_UPDATED") }
    public static var backgroundAssetVersionExternalBetaReleaseStateUpdated: Self { Self(rawValue: "BACKGROUND_ASSET_VERSION_EXTERNAL_BETA_RELEASE_STATE_UPDATED") }
    public static var backgroundAssetVersionInternalBetaReleaseCreated: Self { Self(rawValue: "BACKGROUND_ASSET_VERSION_INTERNAL_BETA_RELEASE_CREATED") }
    public static var backgroundAssetVersionStateUpdated: Self { Self(rawValue: "BACKGROUND_ASSET_VERSION_STATE_UPDATED") }
    public static var betaFeedbackCrashSubmissionCreated: Self { Self(rawValue: "BETA_FEEDBACK_CRASH_SUBMISSION_CREATED") }
    public static var betaFeedbackScreenshotSubmissionCreated: Self { Self(rawValue: "BETA_FEEDBACK_SCREENSHOT_SUBMISSION_CREATED") }
    public static var buildBetaDetailExternalBuildStateUpdated: Self { Self(rawValue: "BUILD_BETA_DETAIL_EXTERNAL_BUILD_STATE_UPDATED") }
    public static var buildUploadStateUpdated: Self { Self(rawValue: "BUILD_UPLOAD_STATE_UPDATED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
