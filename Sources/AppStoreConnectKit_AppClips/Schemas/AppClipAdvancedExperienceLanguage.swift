import Foundation

public struct AppClipAdvancedExperienceLanguage: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var ar: Self { Self(rawValue: "AR") }
    public static var ca: Self { Self(rawValue: "CA") }
    public static var cs: Self { Self(rawValue: "CS") }
    public static var da: Self { Self(rawValue: "DA") }
    public static var de: Self { Self(rawValue: "DE") }
    public static var el: Self { Self(rawValue: "EL") }
    public static var en: Self { Self(rawValue: "EN") }
    public static var es: Self { Self(rawValue: "ES") }
    public static var fi: Self { Self(rawValue: "FI") }
    public static var fr: Self { Self(rawValue: "FR") }
    public static var he: Self { Self(rawValue: "HE") }
    public static var hi: Self { Self(rawValue: "HI") }
    public static var hr: Self { Self(rawValue: "HR") }
    public static var hu: Self { Self(rawValue: "HU") }
    public static var iD: Self { Self(rawValue: "ID") }
    public static var it: Self { Self(rawValue: "IT") }
    public static var ja: Self { Self(rawValue: "JA") }
    public static var ko: Self { Self(rawValue: "KO") }
    public static var ms: Self { Self(rawValue: "MS") }
    public static var nl: Self { Self(rawValue: "NL") }
    public static var no: Self { Self(rawValue: "NO") }
    public static var pl: Self { Self(rawValue: "PL") }
    public static var pt: Self { Self(rawValue: "PT") }
    public static var ro: Self { Self(rawValue: "RO") }
    public static var ru: Self { Self(rawValue: "RU") }
    public static var sk: Self { Self(rawValue: "SK") }
    public static var sv: Self { Self(rawValue: "SV") }
    public static var th: Self { Self(rawValue: "TH") }
    public static var tr: Self { Self(rawValue: "TR") }
    public static var uk: Self { Self(rawValue: "UK") }
    public static var vi: Self { Self(rawValue: "VI") }
    public static var zh: Self { Self(rawValue: "ZH") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
