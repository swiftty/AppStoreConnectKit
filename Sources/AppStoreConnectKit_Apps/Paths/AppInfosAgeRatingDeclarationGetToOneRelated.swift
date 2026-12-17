import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppInfosAgeRatingDeclarationGetToOneRelated: Endpoint {
    public typealias Response = AgeRatingDeclarationResponse

    public var path: String {
        return "/v1/appInfos/\(id)/ageRatingDeclaration"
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
            URLQueryItem(name: "fields[ageRatingDeclarations]", value: parameters.fields[.ageRatingDeclarations]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AgeRatingDeclaration
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AgeRatingDeclarationResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public init() {}

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAgeRatingDeclarations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var advertising: Self { Self(rawValue: "advertising") }
            public static var alcoholTobaccoOrDrugUseOrReferences: Self { Self(rawValue: "alcoholTobaccoOrDrugUseOrReferences") }
            public static var contests: Self { Self(rawValue: "contests") }
            public static var datingAndRelationships: Self { Self(rawValue: "datingAndRelationships") }
            public static var gambling: Self { Self(rawValue: "gambling") }
            public static var gamblingSimulated: Self { Self(rawValue: "gamblingSimulated") }
            public static var gunsOrOtherWeapons: Self { Self(rawValue: "gunsOrOtherWeapons") }
            public static var healthOrWellnessTopics: Self { Self(rawValue: "healthOrWellnessTopics") }
            public static var kidsAgeBand: Self { Self(rawValue: "kidsAgeBand") }
            public static var lootBox: Self { Self(rawValue: "lootBox") }
            public static var medicalOrTreatmentInformation: Self { Self(rawValue: "medicalOrTreatmentInformation") }
            public static var messagingAndChat: Self { Self(rawValue: "messagingAndChat") }
            public static var parentalControls: Self { Self(rawValue: "parentalControls") }
            public static var profanityOrCrudeHumor: Self { Self(rawValue: "profanityOrCrudeHumor") }
            public static var ageAssurance: Self { Self(rawValue: "ageAssurance") }
            public static var sexualContentGraphicAndNudity: Self { Self(rawValue: "sexualContentGraphicAndNudity") }
            public static var sexualContentOrNudity: Self { Self(rawValue: "sexualContentOrNudity") }
            public static var sharedLocation: Self { Self(rawValue: "sharedLocation") }
            public static var socialMedia: Self { Self(rawValue: "socialMedia") }
            public static var socialMediaAgeRestricted: Self { Self(rawValue: "socialMediaAgeRestricted") }
            public static var horrorOrFearThemes: Self { Self(rawValue: "horrorOrFearThemes") }
            public static var matureOrSuggestiveThemes: Self { Self(rawValue: "matureOrSuggestiveThemes") }
            public static var unrestrictedWebAccess: Self { Self(rawValue: "unrestrictedWebAccess") }
            public static var userGeneratedContent: Self { Self(rawValue: "userGeneratedContent") }
            public static var violenceCartoonOrFantasy: Self { Self(rawValue: "violenceCartoonOrFantasy") }
            public static var violenceRealisticProlongedGraphicOrSadistic: Self { Self(rawValue: "violenceRealisticProlongedGraphicOrSadistic") }
            public static var violenceRealistic: Self { Self(rawValue: "violenceRealistic") }
            public static var ageRatingOverride: Self { Self(rawValue: "ageRatingOverride") }
            public static var ageRatingOverrideV2: Self { Self(rawValue: "ageRatingOverrideV2") }
            public static var koreaAgeRatingOverride: Self { Self(rawValue: "koreaAgeRatingOverride") }
            public static var gracRatingClassificationNumber: Self { Self(rawValue: "gracRatingClassificationNumber") }
            public static var developerAgeRatingInfoUrl: Self { Self(rawValue: "developerAgeRatingInfoUrl") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppInfosAgeRatingDeclarationGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ageRatingDeclarations
    public static var ageRatingDeclarations: RelationKey<AppInfosAgeRatingDeclarationGetToOneRelated.Parameters.Fields, [AppInfosAgeRatingDeclarationGetToOneRelated.Parameters.FieldsAgeRatingDeclarations]?> {
        .init(Relation(key: "fields[ageRatingDeclarations]"))
    }
}
