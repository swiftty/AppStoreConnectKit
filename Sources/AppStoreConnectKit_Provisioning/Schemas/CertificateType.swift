import Foundation

public struct CertificateType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var applePay: Self { Self(rawValue: "APPLE_PAY") }
    public static var applePayMerchantIdentity: Self { Self(rawValue: "APPLE_PAY_MERCHANT_IDENTITY") }
    public static var applePayPspIdentity: Self { Self(rawValue: "APPLE_PAY_PSP_IDENTITY") }
    public static var applePayRsa: Self { Self(rawValue: "APPLE_PAY_RSA") }
    public static var developerIDKext: Self { Self(rawValue: "DEVELOPER_ID_KEXT") }
    public static var developerIDKextG2: Self { Self(rawValue: "DEVELOPER_ID_KEXT_G2") }
    public static var developerIDApplication: Self { Self(rawValue: "DEVELOPER_ID_APPLICATION") }
    public static var developerIDApplicationG2: Self { Self(rawValue: "DEVELOPER_ID_APPLICATION_G2") }
    public static var development: Self { Self(rawValue: "DEVELOPMENT") }
    public static var distribution: Self { Self(rawValue: "DISTRIBUTION") }
    public static var identityAccess: Self { Self(rawValue: "IDENTITY_ACCESS") }
    public static var iOSDevelopment: Self { Self(rawValue: "IOS_DEVELOPMENT") }
    public static var iOSDistribution: Self { Self(rawValue: "IOS_DISTRIBUTION") }
    public static var macAppDistribution: Self { Self(rawValue: "MAC_APP_DISTRIBUTION") }
    public static var macInstallerDistribution: Self { Self(rawValue: "MAC_INSTALLER_DISTRIBUTION") }
    public static var macAppDevelopment: Self { Self(rawValue: "MAC_APP_DEVELOPMENT") }
    public static var passTypeID: Self { Self(rawValue: "PASS_TYPE_ID") }
    public static var passTypeIDWithNfc: Self { Self(rawValue: "PASS_TYPE_ID_WITH_NFC") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
