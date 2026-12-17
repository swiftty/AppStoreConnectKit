import Foundation

public struct AppAssetLibraryPlacementType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var appScreenshot: Self { Self(rawValue: "APP_SCREENSHOT") }
    public static var imessageAppScreenshot: Self { Self(rawValue: "IMESSAGE_APP_SCREENSHOT") }
    public static var appPreview: Self { Self(rawValue: "APP_PREVIEW") }
    public static var productPageHeaderAsset: Self { Self(rawValue: "PRODUCT_PAGE_HEADER_ASSET") }
    public static var appStoreSearchResultsAsset: Self { Self(rawValue: "APP_STORE_SEARCH_RESULTS_ASSET") }
    public static var searchResultsAdsAsset: Self { Self(rawValue: "SEARCH_RESULTS_ADS_ASSET") }
    public static var todayTabAdsAsset: Self { Self(rawValue: "TODAY_TAB_ADS_ASSET") }
    public static var eventCardAsset: Self { Self(rawValue: "EVENT_CARD_ASSET") }
    public static var eventDetailsPageAsset: Self { Self(rawValue: "EVENT_DETAILS_PAGE_ASSET") }
    public static var retentionMessageAsset: Self { Self(rawValue: "RETENTION_MESSAGE_ASSET") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
