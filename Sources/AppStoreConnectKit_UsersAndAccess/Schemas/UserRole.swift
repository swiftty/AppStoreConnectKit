import Foundation

public struct UserRole: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var admin: Self { Self(rawValue: "ADMIN") }
    public static var finance: Self { Self(rawValue: "FINANCE") }
    public static var accountHolder: Self { Self(rawValue: "ACCOUNT_HOLDER") }
    public static var sales: Self { Self(rawValue: "SALES") }
    public static var marketing: Self { Self(rawValue: "MARKETING") }
    public static var appManager: Self { Self(rawValue: "APP_MANAGER") }
    public static var developer: Self { Self(rawValue: "DEVELOPER") }
    public static var accessToReports: Self { Self(rawValue: "ACCESS_TO_REPORTS") }
    public static var customerSupport: Self { Self(rawValue: "CUSTOMER_SUPPORT") }
    public static var createApps: Self { Self(rawValue: "CREATE_APPS") }
    public static var cloudManagedDeveloperID: Self { Self(rawValue: "CLOUD_MANAGED_DEVELOPER_ID") }
    public static var cloudManagedAppDistribution: Self { Self(rawValue: "CLOUD_MANAGED_APP_DISTRIBUTION") }
    public static var generateIndividualKeys: Self { Self(rawValue: "GENERATE_INDIVIDUAL_KEYS") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
