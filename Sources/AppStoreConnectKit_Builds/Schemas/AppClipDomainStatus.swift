import Foundation
import AppStoreConnectKit_Core

public struct AppClipDomainStatus: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipDomainStatuses

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClipDomainStatuses,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension AppClipDomainStatus {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDomainStatuses
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var domains: [Domains]?

        public var lastUpdatedDate: String?

        public init(
            domains: [Domains]? = nil,
            lastUpdatedDate: String? = nil
        ) {
            self.domains = domains
            self.lastUpdatedDate = lastUpdatedDate
        }

        private enum CodingKeys: String, CodingKey {
            case domains
            case lastUpdatedDate
        }
    }
}

extension AppClipDomainStatus.Attributes {
    public struct Domains: Hashable, Codable, Sendable {
        public var domain: String?

        public var isValid: Bool?

        public var lastUpdatedDate: String?

        public var errorCode: ErrorCode?

        public init(
            domain: String? = nil,
            isValid: Bool? = nil,
            lastUpdatedDate: String? = nil,
            errorCode: ErrorCode? = nil
        ) {
            self.domain = domain
            self.isValid = isValid
            self.lastUpdatedDate = lastUpdatedDate
            self.errorCode = errorCode
        }

        private enum CodingKeys: String, CodingKey {
            case domain
            case isValid
            case lastUpdatedDate
            case errorCode
        }
    }
}

extension AppClipDomainStatus.Attributes.Domains {
    public struct ErrorCode: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var badHttpResponse: Self { Self(rawValue: "BAD_HTTP_RESPONSE") }
        public static var badJsonContent: Self { Self(rawValue: "BAD_JSON_CONTENT") }
        public static var badPkcs7Signature: Self { Self(rawValue: "BAD_PKCS7_SIGNATURE") }
        public static var cannotReachAasaFile: Self { Self(rawValue: "CANNOT_REACH_AASA_FILE") }
        public static var crossSiteRedirectsForbidden: Self { Self(rawValue: "CROSS_SITE_REDIRECTS_FORBIDDEN") }
        public static var dnsError: Self { Self(rawValue: "DNS_ERROR") }
        public static var insecureRedirectsForbidden: Self { Self(rawValue: "INSECURE_REDIRECTS_FORBIDDEN") }
        public static var invalidEntitlementMissingSection: Self { Self(rawValue: "INVALID_ENTITLEMENT_MISSING_SECTION") }
        public static var invalidEntitlementSyntaxError: Self { Self(rawValue: "INVALID_ENTITLEMENT_SYNTAX_ERROR") }
        public static var invalidEntitlementUnhandledSection: Self { Self(rawValue: "INVALID_ENTITLEMENT_UNHANDLED_SECTION") }
        public static var invalidEntitlementUnknownID: Self { Self(rawValue: "INVALID_ENTITLEMENT_UNKNOWN_ID") }
        public static var networkError: Self { Self(rawValue: "NETWORK_ERROR") }
        public static var networkErrorTemporary: Self { Self(rawValue: "NETWORK_ERROR_TEMPORARY") }
        public static var otherError: Self { Self(rawValue: "OTHER_ERROR") }
        public static var timeout: Self { Self(rawValue: "TIMEOUT") }
        public static var tlsError: Self { Self(rawValue: "TLS_ERROR") }
        public static var tooManyRedirects: Self { Self(rawValue: "TOO_MANY_REDIRECTS") }
        public static var unexpectedError: Self { Self(rawValue: "UNEXPECTED_ERROR") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
