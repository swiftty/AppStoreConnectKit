import Foundation

public struct CapabilityType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var icloud: Self { Self(rawValue: "ICLOUD") }
    public static var inAppPurchase: Self { Self(rawValue: "IN_APP_PURCHASE") }
    public static var gameCenter: Self { Self(rawValue: "GAME_CENTER") }
    public static var pushNotifications: Self { Self(rawValue: "PUSH_NOTIFICATIONS") }
    public static var wallet: Self { Self(rawValue: "WALLET") }
    public static var interAppAudio: Self { Self(rawValue: "INTER_APP_AUDIO") }
    public static var maps: Self { Self(rawValue: "MAPS") }
    public static var associatedDomains: Self { Self(rawValue: "ASSOCIATED_DOMAINS") }
    public static var personalVpn: Self { Self(rawValue: "PERSONAL_VPN") }
    public static var appGroups: Self { Self(rawValue: "APP_GROUPS") }
    public static var healthkit: Self { Self(rawValue: "HEALTHKIT") }
    public static var homekit: Self { Self(rawValue: "HOMEKIT") }
    public static var wirelessAccessoryConfiguration: Self { Self(rawValue: "WIRELESS_ACCESSORY_CONFIGURATION") }
    public static var applePay: Self { Self(rawValue: "APPLE_PAY") }
    public static var dataProtection: Self { Self(rawValue: "DATA_PROTECTION") }
    public static var sirikit: Self { Self(rawValue: "SIRIKIT") }
    public static var networkExtensions: Self { Self(rawValue: "NETWORK_EXTENSIONS") }
    public static var multipath: Self { Self(rawValue: "MULTIPATH") }
    public static var hotSpot: Self { Self(rawValue: "HOT_SPOT") }
    public static var nfcTagReading: Self { Self(rawValue: "NFC_TAG_READING") }
    public static var classkit: Self { Self(rawValue: "CLASSKIT") }
    public static var autofillCredentialProvider: Self { Self(rawValue: "AUTOFILL_CREDENTIAL_PROVIDER") }
    public static var accessWifiInformation: Self { Self(rawValue: "ACCESS_WIFI_INFORMATION") }
    public static var networkCustomProtocol: Self { Self(rawValue: "NETWORK_CUSTOM_PROTOCOL") }
    public static var coremediaHlsLowLatency: Self { Self(rawValue: "COREMEDIA_HLS_LOW_LATENCY") }
    public static var systemExtensionInstall: Self { Self(rawValue: "SYSTEM_EXTENSION_INSTALL") }
    public static var userManagement: Self { Self(rawValue: "USER_MANAGEMENT") }
    public static var appleIDAuth: Self { Self(rawValue: "APPLE_ID_AUTH") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
