import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct PassTypeIdsCertificatesGetToManyRelated: Endpoint {
    public typealias Response = CertificatesResponse

    public var path: String {
        return "/v1/passTypeIds/\(id)/certificates"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters = Parameters()

    public init(
        id: String,
        parameters: Parameters = Parameters()
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[displayName]", value: parameters.filter[.displayName]?.joined(separator: ",")),
            URLQueryItem(name: "filter[certificateType]", value: parameters.filter[.certificateType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[serialNumber]", value: parameters.filter[.serialNumber]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[certificates]", value: parameters.fields[.certificates]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[passTypeIds]", value: parameters.fields[.passTypeIds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Certificates
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CertificatesResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
            self.limit = limit
            self.include = include
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterCertificateType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var displayName: Self { Self(rawValue: "displayName") }
            public static var displayNameDesc: Self { Self(rawValue: "-displayName") }
            public static var certificateType: Self { Self(rawValue: "certificateType") }
            public static var certificateTypeDesc: Self { Self(rawValue: "-certificateType") }
            public static var serialNumber: Self { Self(rawValue: "serialNumber") }
            public static var serialNumberDesc: Self { Self(rawValue: "-serialNumber") }
            public static var id: Self { Self(rawValue: "id") }
            public static var iDDesc: Self { Self(rawValue: "-id") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCertificates: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var certificateType: Self { Self(rawValue: "certificateType") }
            public static var displayName: Self { Self(rawValue: "displayName") }
            public static var serialNumber: Self { Self(rawValue: "serialNumber") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var certificateContent: Self { Self(rawValue: "certificateContent") }
            public static var activated: Self { Self(rawValue: "activated") }
            public static var passTypeId: Self { Self(rawValue: "passTypeId") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsPassTypeIds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var identifier: Self { Self(rawValue: "identifier") }
            public static var certificates: Self { Self(rawValue: "certificates") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case passTypeId
        }
    }
}

extension RelationKey where Group == PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'displayName'
    public static var displayName: RelationKey<PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[displayName]"))
    }
}

extension RelationKey where Group == PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'certificateType'
    public static var certificateType: RelationKey<PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter, [PassTypeIdsCertificatesGetToManyRelated.Parameters.FilterCertificateType]?> {
        .init(Relation(key: "filter[certificateType]"))
    }
}

extension RelationKey where Group == PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'serialNumber'
    public static var serialNumber: RelationKey<PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[serialNumber]"))
    }
}

extension RelationKey where Group == PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<PassTypeIdsCertificatesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == PassTypeIdsCertificatesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type certificates
    public static var certificates: RelationKey<PassTypeIdsCertificatesGetToManyRelated.Parameters.Fields, [PassTypeIdsCertificatesGetToManyRelated.Parameters.FieldsCertificates]?> {
        .init(Relation(key: "fields[certificates]"))
    }
}

extension RelationKey where Group == PassTypeIdsCertificatesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type passTypeIds
    public static var passTypeIds: RelationKey<PassTypeIdsCertificatesGetToManyRelated.Parameters.Fields, [PassTypeIdsCertificatesGetToManyRelated.Parameters.FieldsPassTypeIds]?> {
        .init(Relation(key: "fields[passTypeIds]"))
    }
}
