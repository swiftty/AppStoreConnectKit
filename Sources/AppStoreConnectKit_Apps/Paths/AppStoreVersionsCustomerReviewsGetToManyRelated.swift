import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionsCustomerReviewsGetToManyRelated: Endpoint {
    public typealias Response = CustomerReviewsResponse

    public var path: String {
        return "/v1/appStoreVersions/\(id)/customerReviews"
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
            URLQueryItem(name: "filter[territory]", value: parameters.filter[.territory]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[rating]", value: parameters.filter[.rating]?.joined(separator: ",")),
            URLQueryItem(name: "filter[reviewTerritory]", value: parameters.filter[.reviewTerritory]?.joined(separator: ",")),
            URLQueryItem(name: "exists[publishedResponse]", value: parameters.exists[.publishedResponse].map { String(describing: $0) }),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[customerReviews]", value: parameters.fields[.customerReviews]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[customerReviewResponses]", value: parameters.fields[.customerReviewResponses]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of CustomerReviews
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CustomerReviewsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var exists: Exists = Exists()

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

        public struct Exists: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Exists, T>) -> T {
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

        public struct FilterTerritory: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var abw: Self { Self(rawValue: "ABW") }
            public static var afg: Self { Self(rawValue: "AFG") }
            public static var ago: Self { Self(rawValue: "AGO") }
            public static var aia: Self { Self(rawValue: "AIA") }
            public static var alb: Self { Self(rawValue: "ALB") }
            public static var and: Self { Self(rawValue: "AND") }
            public static var ant: Self { Self(rawValue: "ANT") }
            public static var are: Self { Self(rawValue: "ARE") }
            public static var arg: Self { Self(rawValue: "ARG") }
            public static var arm: Self { Self(rawValue: "ARM") }
            public static var asm: Self { Self(rawValue: "ASM") }
            public static var atg: Self { Self(rawValue: "ATG") }
            public static var aus: Self { Self(rawValue: "AUS") }
            public static var aut: Self { Self(rawValue: "AUT") }
            public static var aze: Self { Self(rawValue: "AZE") }
            public static var bdi: Self { Self(rawValue: "BDI") }
            public static var bel: Self { Self(rawValue: "BEL") }
            public static var ben: Self { Self(rawValue: "BEN") }
            public static var bes: Self { Self(rawValue: "BES") }
            public static var bfa: Self { Self(rawValue: "BFA") }
            public static var bgd: Self { Self(rawValue: "BGD") }
            public static var bgr: Self { Self(rawValue: "BGR") }
            public static var bhr: Self { Self(rawValue: "BHR") }
            public static var bhs: Self { Self(rawValue: "BHS") }
            public static var bih: Self { Self(rawValue: "BIH") }
            public static var blr: Self { Self(rawValue: "BLR") }
            public static var blz: Self { Self(rawValue: "BLZ") }
            public static var bmu: Self { Self(rawValue: "BMU") }
            public static var bol: Self { Self(rawValue: "BOL") }
            public static var bra: Self { Self(rawValue: "BRA") }
            public static var brb: Self { Self(rawValue: "BRB") }
            public static var brn: Self { Self(rawValue: "BRN") }
            public static var btn: Self { Self(rawValue: "BTN") }
            public static var bwa: Self { Self(rawValue: "BWA") }
            public static var caf: Self { Self(rawValue: "CAF") }
            public static var can: Self { Self(rawValue: "CAN") }
            public static var che: Self { Self(rawValue: "CHE") }
            public static var chl: Self { Self(rawValue: "CHL") }
            public static var chn: Self { Self(rawValue: "CHN") }
            public static var civ: Self { Self(rawValue: "CIV") }
            public static var cmr: Self { Self(rawValue: "CMR") }
            public static var cod: Self { Self(rawValue: "COD") }
            public static var cog: Self { Self(rawValue: "COG") }
            public static var cok: Self { Self(rawValue: "COK") }
            public static var col: Self { Self(rawValue: "COL") }
            public static var com: Self { Self(rawValue: "COM") }
            public static var cpv: Self { Self(rawValue: "CPV") }
            public static var cri: Self { Self(rawValue: "CRI") }
            public static var cub: Self { Self(rawValue: "CUB") }
            public static var cuw: Self { Self(rawValue: "CUW") }
            public static var cxr: Self { Self(rawValue: "CXR") }
            public static var cym: Self { Self(rawValue: "CYM") }
            public static var cyp: Self { Self(rawValue: "CYP") }
            public static var cze: Self { Self(rawValue: "CZE") }
            public static var deu: Self { Self(rawValue: "DEU") }
            public static var dji: Self { Self(rawValue: "DJI") }
            public static var dma: Self { Self(rawValue: "DMA") }
            public static var dnk: Self { Self(rawValue: "DNK") }
            public static var dom: Self { Self(rawValue: "DOM") }
            public static var dza: Self { Self(rawValue: "DZA") }
            public static var ecu: Self { Self(rawValue: "ECU") }
            public static var egy: Self { Self(rawValue: "EGY") }
            public static var eri: Self { Self(rawValue: "ERI") }
            public static var esp: Self { Self(rawValue: "ESP") }
            public static var est: Self { Self(rawValue: "EST") }
            public static var eth: Self { Self(rawValue: "ETH") }
            public static var fin: Self { Self(rawValue: "FIN") }
            public static var fji: Self { Self(rawValue: "FJI") }
            public static var flk: Self { Self(rawValue: "FLK") }
            public static var fra: Self { Self(rawValue: "FRA") }
            public static var fro: Self { Self(rawValue: "FRO") }
            public static var fsm: Self { Self(rawValue: "FSM") }
            public static var gab: Self { Self(rawValue: "GAB") }
            public static var gbr: Self { Self(rawValue: "GBR") }
            public static var geo: Self { Self(rawValue: "GEO") }
            public static var ggy: Self { Self(rawValue: "GGY") }
            public static var gha: Self { Self(rawValue: "GHA") }
            public static var gib: Self { Self(rawValue: "GIB") }
            public static var gin: Self { Self(rawValue: "GIN") }
            public static var glp: Self { Self(rawValue: "GLP") }
            public static var gmb: Self { Self(rawValue: "GMB") }
            public static var gnb: Self { Self(rawValue: "GNB") }
            public static var gnq: Self { Self(rawValue: "GNQ") }
            public static var grc: Self { Self(rawValue: "GRC") }
            public static var grd: Self { Self(rawValue: "GRD") }
            public static var grl: Self { Self(rawValue: "GRL") }
            public static var gtm: Self { Self(rawValue: "GTM") }
            public static var guf: Self { Self(rawValue: "GUF") }
            public static var gum: Self { Self(rawValue: "GUM") }
            public static var guy: Self { Self(rawValue: "GUY") }
            public static var hkg: Self { Self(rawValue: "HKG") }
            public static var hnd: Self { Self(rawValue: "HND") }
            public static var hrv: Self { Self(rawValue: "HRV") }
            public static var hti: Self { Self(rawValue: "HTI") }
            public static var hun: Self { Self(rawValue: "HUN") }
            public static var idn: Self { Self(rawValue: "IDN") }
            public static var imn: Self { Self(rawValue: "IMN") }
            public static var ind: Self { Self(rawValue: "IND") }
            public static var irl: Self { Self(rawValue: "IRL") }
            public static var irq: Self { Self(rawValue: "IRQ") }
            public static var isl: Self { Self(rawValue: "ISL") }
            public static var isr: Self { Self(rawValue: "ISR") }
            public static var ita: Self { Self(rawValue: "ITA") }
            public static var jam: Self { Self(rawValue: "JAM") }
            public static var jey: Self { Self(rawValue: "JEY") }
            public static var jor: Self { Self(rawValue: "JOR") }
            public static var jpn: Self { Self(rawValue: "JPN") }
            public static var kaz: Self { Self(rawValue: "KAZ") }
            public static var ken: Self { Self(rawValue: "KEN") }
            public static var kgz: Self { Self(rawValue: "KGZ") }
            public static var khm: Self { Self(rawValue: "KHM") }
            public static var kir: Self { Self(rawValue: "KIR") }
            public static var kna: Self { Self(rawValue: "KNA") }
            public static var kor: Self { Self(rawValue: "KOR") }
            public static var kwt: Self { Self(rawValue: "KWT") }
            public static var lao: Self { Self(rawValue: "LAO") }
            public static var lbn: Self { Self(rawValue: "LBN") }
            public static var lbr: Self { Self(rawValue: "LBR") }
            public static var lby: Self { Self(rawValue: "LBY") }
            public static var lca: Self { Self(rawValue: "LCA") }
            public static var lie: Self { Self(rawValue: "LIE") }
            public static var lka: Self { Self(rawValue: "LKA") }
            public static var lso: Self { Self(rawValue: "LSO") }
            public static var ltu: Self { Self(rawValue: "LTU") }
            public static var lux: Self { Self(rawValue: "LUX") }
            public static var lva: Self { Self(rawValue: "LVA") }
            public static var mac: Self { Self(rawValue: "MAC") }
            public static var mar: Self { Self(rawValue: "MAR") }
            public static var mco: Self { Self(rawValue: "MCO") }
            public static var mda: Self { Self(rawValue: "MDA") }
            public static var mdg: Self { Self(rawValue: "MDG") }
            public static var mdv: Self { Self(rawValue: "MDV") }
            public static var mex: Self { Self(rawValue: "MEX") }
            public static var mhl: Self { Self(rawValue: "MHL") }
            public static var mkd: Self { Self(rawValue: "MKD") }
            public static var mli: Self { Self(rawValue: "MLI") }
            public static var mlt: Self { Self(rawValue: "MLT") }
            public static var mmr: Self { Self(rawValue: "MMR") }
            public static var mne: Self { Self(rawValue: "MNE") }
            public static var mng: Self { Self(rawValue: "MNG") }
            public static var mnp: Self { Self(rawValue: "MNP") }
            public static var moz: Self { Self(rawValue: "MOZ") }
            public static var mrt: Self { Self(rawValue: "MRT") }
            public static var msr: Self { Self(rawValue: "MSR") }
            public static var mtq: Self { Self(rawValue: "MTQ") }
            public static var mus: Self { Self(rawValue: "MUS") }
            public static var mwi: Self { Self(rawValue: "MWI") }
            public static var mys: Self { Self(rawValue: "MYS") }
            public static var myt: Self { Self(rawValue: "MYT") }
            public static var nam: Self { Self(rawValue: "NAM") }
            public static var ncl: Self { Self(rawValue: "NCL") }
            public static var ner: Self { Self(rawValue: "NER") }
            public static var nfk: Self { Self(rawValue: "NFK") }
            public static var nga: Self { Self(rawValue: "NGA") }
            public static var nic: Self { Self(rawValue: "NIC") }
            public static var niu: Self { Self(rawValue: "NIU") }
            public static var nld: Self { Self(rawValue: "NLD") }
            public static var nor: Self { Self(rawValue: "NOR") }
            public static var npl: Self { Self(rawValue: "NPL") }
            public static var nru: Self { Self(rawValue: "NRU") }
            public static var nzl: Self { Self(rawValue: "NZL") }
            public static var omn: Self { Self(rawValue: "OMN") }
            public static var pak: Self { Self(rawValue: "PAK") }
            public static var pan: Self { Self(rawValue: "PAN") }
            public static var per: Self { Self(rawValue: "PER") }
            public static var phl: Self { Self(rawValue: "PHL") }
            public static var plw: Self { Self(rawValue: "PLW") }
            public static var png: Self { Self(rawValue: "PNG") }
            public static var pol: Self { Self(rawValue: "POL") }
            public static var pri: Self { Self(rawValue: "PRI") }
            public static var prt: Self { Self(rawValue: "PRT") }
            public static var pry: Self { Self(rawValue: "PRY") }
            public static var pse: Self { Self(rawValue: "PSE") }
            public static var pyf: Self { Self(rawValue: "PYF") }
            public static var qat: Self { Self(rawValue: "QAT") }
            public static var reu: Self { Self(rawValue: "REU") }
            public static var rou: Self { Self(rawValue: "ROU") }
            public static var rus: Self { Self(rawValue: "RUS") }
            public static var rwa: Self { Self(rawValue: "RWA") }
            public static var sau: Self { Self(rawValue: "SAU") }
            public static var sen: Self { Self(rawValue: "SEN") }
            public static var sgp: Self { Self(rawValue: "SGP") }
            public static var shn: Self { Self(rawValue: "SHN") }
            public static var slb: Self { Self(rawValue: "SLB") }
            public static var sle: Self { Self(rawValue: "SLE") }
            public static var slv: Self { Self(rawValue: "SLV") }
            public static var smr: Self { Self(rawValue: "SMR") }
            public static var som: Self { Self(rawValue: "SOM") }
            public static var spm: Self { Self(rawValue: "SPM") }
            public static var srb: Self { Self(rawValue: "SRB") }
            public static var ssd: Self { Self(rawValue: "SSD") }
            public static var stp: Self { Self(rawValue: "STP") }
            public static var sur: Self { Self(rawValue: "SUR") }
            public static var svk: Self { Self(rawValue: "SVK") }
            public static var svn: Self { Self(rawValue: "SVN") }
            public static var swe: Self { Self(rawValue: "SWE") }
            public static var swz: Self { Self(rawValue: "SWZ") }
            public static var sxm: Self { Self(rawValue: "SXM") }
            public static var syc: Self { Self(rawValue: "SYC") }
            public static var tca: Self { Self(rawValue: "TCA") }
            public static var tcd: Self { Self(rawValue: "TCD") }
            public static var tgo: Self { Self(rawValue: "TGO") }
            public static var tha: Self { Self(rawValue: "THA") }
            public static var tjk: Self { Self(rawValue: "TJK") }
            public static var tkm: Self { Self(rawValue: "TKM") }
            public static var tls: Self { Self(rawValue: "TLS") }
            public static var ton: Self { Self(rawValue: "TON") }
            public static var tto: Self { Self(rawValue: "TTO") }
            public static var tun: Self { Self(rawValue: "TUN") }
            public static var tur: Self { Self(rawValue: "TUR") }
            public static var tuv: Self { Self(rawValue: "TUV") }
            public static var twn: Self { Self(rawValue: "TWN") }
            public static var tza: Self { Self(rawValue: "TZA") }
            public static var uga: Self { Self(rawValue: "UGA") }
            public static var ukr: Self { Self(rawValue: "UKR") }
            public static var umi: Self { Self(rawValue: "UMI") }
            public static var ury: Self { Self(rawValue: "URY") }
            public static var usa: Self { Self(rawValue: "USA") }
            public static var uzb: Self { Self(rawValue: "UZB") }
            public static var vat: Self { Self(rawValue: "VAT") }
            public static var vct: Self { Self(rawValue: "VCT") }
            public static var ven: Self { Self(rawValue: "VEN") }
            public static var vgb: Self { Self(rawValue: "VGB") }
            public static var vir: Self { Self(rawValue: "VIR") }
            public static var vnm: Self { Self(rawValue: "VNM") }
            public static var vut: Self { Self(rawValue: "VUT") }
            public static var wlf: Self { Self(rawValue: "WLF") }
            public static var wsm: Self { Self(rawValue: "WSM") }
            public static var xks: Self { Self(rawValue: "XKS") }
            public static var yem: Self { Self(rawValue: "YEM") }
            public static var zaf: Self { Self(rawValue: "ZAF") }
            public static var zmb: Self { Self(rawValue: "ZMB") }
            public static var zwe: Self { Self(rawValue: "ZWE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var rating: Self { Self(rawValue: "rating") }
            public static var ratingDesc: Self { Self(rawValue: "-rating") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var createdDateDesc: Self { Self(rawValue: "-createdDate") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCustomerReviews: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var rating: Self { Self(rawValue: "rating") }
            public static var title: Self { Self(rawValue: "title") }
            public static var body: Self { Self(rawValue: "body") }
            public static var reviewerNickname: Self { Self(rawValue: "reviewerNickname") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var response: Self { Self(rawValue: "response") }
            public static var reviewTerritory: Self { Self(rawValue: "reviewTerritory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCustomerReviewResponses: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var responseBody: Self { Self(rawValue: "responseBody") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var review: Self { Self(rawValue: "review") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var response: Self { Self(rawValue: "response") }
            public static var reviewTerritory: Self { Self(rawValue: "reviewTerritory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'territory'
    public static var territory: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Filter, [AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.FilterTerritory]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'rating'
    public static var rating: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[rating]"))
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'reviewTerritory'
    public static var reviewTerritory: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[reviewTerritory]"))
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Exists {
    /// filter by publishedResponse
    public static var publishedResponse: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Exists, Bool?> {
        .init(Relation(key: "exists[publishedResponse]"))
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type customerReviews
    public static var customerReviews: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Fields, [AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.FieldsCustomerReviews]?> {
        .init(Relation(key: "fields[customerReviews]"))
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type customerReviewResponses
    public static var customerReviewResponses: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Fields, [AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.FieldsCustomerReviewResponses]?> {
        .init(Relation(key: "fields[customerReviewResponses]"))
    }
}

extension RelationKey where Group == AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.Fields, [AppStoreVersionsCustomerReviewsGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}
