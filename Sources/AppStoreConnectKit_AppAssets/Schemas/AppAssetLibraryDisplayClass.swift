import Foundation

public struct AppAssetLibraryDisplayClass: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var `default`: Self { Self(rawValue: "DEFAULT") }
    public static var watchUltra: Self { Self(rawValue: "WATCH_ULTRA") }
    public static var watchSeries10: Self { Self(rawValue: "WATCH_SERIES_10") }
    public static var watchSeries7: Self { Self(rawValue: "WATCH_SERIES_7") }
    public static var watchSeries4: Self { Self(rawValue: "WATCH_SERIES_4") }
    public static var watchSeries3: Self { Self(rawValue: "WATCH_SERIES_3") }
    public static var iphoneDuo: Self { Self(rawValue: "IPHONE_DUO") }
    public static var iphoneDynamicIslandLargeDisplay: Self { Self(rawValue: "IPHONE_DYNAMIC_ISLAND_LARGE_DISPLAY") }
    public static var iphoneDynamicIslandMediumDisplay: Self { Self(rawValue: "IPHONE_DYNAMIC_ISLAND_MEDIUM_DISPLAY") }
    public static var iphoneFaceIDLargeDisplay: Self { Self(rawValue: "IPHONE_FACE_ID_LARGE_DISPLAY") }
    public static var iphoneFaceIDMediumDisplay: Self { Self(rawValue: "IPHONE_FACE_ID_MEDIUM_DISPLAY") }
    public static var iphoneHomeButtonLargeDisplay: Self { Self(rawValue: "IPHONE_HOME_BUTTON_LARGE_DISPLAY") }
    public static var iphoneHomeButtonMediumDisplay: Self { Self(rawValue: "IPHONE_HOME_BUTTON_MEDIUM_DISPLAY") }
    public static var iphoneHomeButton40Display: Self { Self(rawValue: "IPHONE_HOME_BUTTON_40_DISPLAY") }
    public static var iphoneHomeButton35Display: Self { Self(rawValue: "IPHONE_HOME_BUTTON_35_DISPLAY") }
    public static var ipad13Display: Self { Self(rawValue: "IPAD_13_DISPLAY") }
    public static var ipad11Display: Self { Self(rawValue: "IPAD_11_DISPLAY") }
    public static var ipad129Display: Self { Self(rawValue: "IPAD_129_DISPLAY") }
    public static var ipad105Display: Self { Self(rawValue: "IPAD_105_DISPLAY") }
    public static var ipad97Display: Self { Self(rawValue: "IPAD_97_DISPLAY") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
