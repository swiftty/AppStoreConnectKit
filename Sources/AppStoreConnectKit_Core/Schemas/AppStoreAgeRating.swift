import Foundation

public struct AppStoreAgeRating: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var l: Self { Self(rawValue: "L") }
    public static var all: Self { Self(rawValue: "ALL") }
    public static var zeroZero: Self { Self(rawValue: "ZERO_ZERO") }
    public static var onePlus: Self { Self(rawValue: "ONE_PLUS") }
    public static var twoPlus: Self { Self(rawValue: "TWO_PLUS") }
    public static var threePlus: Self { Self(rawValue: "THREE_PLUS") }
    public static var fourPlus: Self { Self(rawValue: "FOUR_PLUS") }
    public static var fivePlus: Self { Self(rawValue: "FIVE_PLUS") }
    public static var sixPlus: Self { Self(rawValue: "SIX_PLUS") }
    public static var sevenPlus: Self { Self(rawValue: "SEVEN_PLUS") }
    public static var eightPlus: Self { Self(rawValue: "EIGHT_PLUS") }
    public static var ninePlus: Self { Self(rawValue: "NINE_PLUS") }
    public static var tenPlus: Self { Self(rawValue: "TEN_PLUS") }
    public static var elevenPlus: Self { Self(rawValue: "ELEVEN_PLUS") }
    public static var twelvePlus: Self { Self(rawValue: "TWELVE_PLUS") }
    public static var thirteenPlus: Self { Self(rawValue: "THIRTEEN_PLUS") }
    public static var fourteenPlus: Self { Self(rawValue: "FOURTEEN_PLUS") }
    public static var fifteenPlus: Self { Self(rawValue: "FIFTEEN_PLUS") }
    public static var sixteenPlus: Self { Self(rawValue: "SIXTEEN_PLUS") }
    public static var seventeenPlus: Self { Self(rawValue: "SEVENTEEN_PLUS") }
    public static var eighteenPlus: Self { Self(rawValue: "EIGHTEEN_PLUS") }
    public static var nineteenPlus: Self { Self(rawValue: "NINETEEN_PLUS") }
    public static var twentyPlus: Self { Self(rawValue: "TWENTY_PLUS") }
    public static var twentyOnePlus: Self { Self(rawValue: "TWENTY_ONE_PLUS") }
    public static var unrated: Self { Self(rawValue: "UNRATED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
