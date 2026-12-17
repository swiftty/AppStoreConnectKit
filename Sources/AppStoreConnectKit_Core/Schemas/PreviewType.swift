import Foundation

public struct PreviewType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var iphone67: Self { Self(rawValue: "IPHONE_67") }
    public static var iphone61: Self { Self(rawValue: "IPHONE_61") }
    public static var iphone65: Self { Self(rawValue: "IPHONE_65") }
    public static var iphone58: Self { Self(rawValue: "IPHONE_58") }
    public static var iphone55: Self { Self(rawValue: "IPHONE_55") }
    public static var iphone47: Self { Self(rawValue: "IPHONE_47") }
    public static var iphone40: Self { Self(rawValue: "IPHONE_40") }
    public static var iphone35: Self { Self(rawValue: "IPHONE_35") }
    public static var ipadPro3gen129: Self { Self(rawValue: "IPAD_PRO_3GEN_129") }
    public static var ipadPro3gen11: Self { Self(rawValue: "IPAD_PRO_3GEN_11") }
    public static var ipadPro129: Self { Self(rawValue: "IPAD_PRO_129") }
    public static var ipad105: Self { Self(rawValue: "IPAD_105") }
    public static var ipad97: Self { Self(rawValue: "IPAD_97") }
    public static var desktop: Self { Self(rawValue: "DESKTOP") }
    public static var appleTv: Self { Self(rawValue: "APPLE_TV") }
    public static var appleVisionPro: Self { Self(rawValue: "APPLE_VISION_PRO") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
