import Foundation

public struct ScreenshotDisplayType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var appIphone67: Self { Self(rawValue: "APP_IPHONE_67") }
    public static var appIphone61: Self { Self(rawValue: "APP_IPHONE_61") }
    public static var appIphone65: Self { Self(rawValue: "APP_IPHONE_65") }
    public static var appIphone58: Self { Self(rawValue: "APP_IPHONE_58") }
    public static var appIphone55: Self { Self(rawValue: "APP_IPHONE_55") }
    public static var appIphone47: Self { Self(rawValue: "APP_IPHONE_47") }
    public static var appIphone40: Self { Self(rawValue: "APP_IPHONE_40") }
    public static var appIphone35: Self { Self(rawValue: "APP_IPHONE_35") }
    public static var appIpadPro3gen129: Self { Self(rawValue: "APP_IPAD_PRO_3GEN_129") }
    public static var appIpadPro3gen11: Self { Self(rawValue: "APP_IPAD_PRO_3GEN_11") }
    public static var appIpadPro129: Self { Self(rawValue: "APP_IPAD_PRO_129") }
    public static var appIpad105: Self { Self(rawValue: "APP_IPAD_105") }
    public static var appIpad97: Self { Self(rawValue: "APP_IPAD_97") }
    public static var appDesktop: Self { Self(rawValue: "APP_DESKTOP") }
    public static var appWatchUltra: Self { Self(rawValue: "APP_WATCH_ULTRA") }
    public static var appWatchSeries10: Self { Self(rawValue: "APP_WATCH_SERIES_10") }
    public static var appWatchSeries7: Self { Self(rawValue: "APP_WATCH_SERIES_7") }
    public static var appWatchSeries4: Self { Self(rawValue: "APP_WATCH_SERIES_4") }
    public static var appWatchSeries3: Self { Self(rawValue: "APP_WATCH_SERIES_3") }
    public static var appAppleTv: Self { Self(rawValue: "APP_APPLE_TV") }
    public static var appAppleVisionPro: Self { Self(rawValue: "APP_APPLE_VISION_PRO") }
    public static var imessageAppIphone67: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_67") }
    public static var imessageAppIphone61: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_61") }
    public static var imessageAppIphone65: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_65") }
    public static var imessageAppIphone58: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_58") }
    public static var imessageAppIphone55: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_55") }
    public static var imessageAppIphone47: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_47") }
    public static var imessageAppIphone40: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_40") }
    public static var imessageAppIpadPro3gen129: Self { Self(rawValue: "IMESSAGE_APP_IPAD_PRO_3GEN_129") }
    public static var imessageAppIpadPro3gen11: Self { Self(rawValue: "IMESSAGE_APP_IPAD_PRO_3GEN_11") }
    public static var imessageAppIpadPro129: Self { Self(rawValue: "IMESSAGE_APP_IPAD_PRO_129") }
    public static var imessageAppIpad105: Self { Self(rawValue: "IMESSAGE_APP_IPAD_105") }
    public static var imessageAppIpad97: Self { Self(rawValue: "IMESSAGE_APP_IPAD_97") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
