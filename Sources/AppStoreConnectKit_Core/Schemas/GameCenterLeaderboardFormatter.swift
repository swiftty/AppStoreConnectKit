import Foundation

public struct GameCenterLeaderboardFormatter: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var integer: Self { Self(rawValue: "INTEGER") }
    public static var decimalPoint1Place: Self { Self(rawValue: "DECIMAL_POINT_1_PLACE") }
    public static var decimalPoint2Place: Self { Self(rawValue: "DECIMAL_POINT_2_PLACE") }
    public static var decimalPoint3Place: Self { Self(rawValue: "DECIMAL_POINT_3_PLACE") }
    public static var elapsedTimeCentisecond: Self { Self(rawValue: "ELAPSED_TIME_CENTISECOND") }
    public static var elapsedTimeMinute: Self { Self(rawValue: "ELAPSED_TIME_MINUTE") }
    public static var elapsedTimeSecond: Self { Self(rawValue: "ELAPSED_TIME_SECOND") }
    public static var moneyPoundDecimal: Self { Self(rawValue: "MONEY_POUND_DECIMAL") }
    public static var moneyPound: Self { Self(rawValue: "MONEY_POUND") }
    public static var moneyDollarDecimal: Self { Self(rawValue: "MONEY_DOLLAR_DECIMAL") }
    public static var moneyDollar: Self { Self(rawValue: "MONEY_DOLLAR") }
    public static var moneyEuroDecimal: Self { Self(rawValue: "MONEY_EURO_DECIMAL") }
    public static var moneyEuro: Self { Self(rawValue: "MONEY_EURO") }
    public static var moneyFrancDecimal: Self { Self(rawValue: "MONEY_FRANC_DECIMAL") }
    public static var moneyFranc: Self { Self(rawValue: "MONEY_FRANC") }
    public static var moneyKronerDecimal: Self { Self(rawValue: "MONEY_KRONER_DECIMAL") }
    public static var moneyKroner: Self { Self(rawValue: "MONEY_KRONER") }
    public static var moneyYen: Self { Self(rawValue: "MONEY_YEN") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
