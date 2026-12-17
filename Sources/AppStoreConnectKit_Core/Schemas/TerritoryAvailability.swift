import Foundation

public struct TerritoryAvailability: Hashable, Codable, Sendable {
    public var type: `Type` = .territoryAvailabilities

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .territoryAvailabilities,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension TerritoryAvailability {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territoryAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var available: Bool?

        public var releaseDate: String?

        public var preOrderEnabled: Bool?

        public var preOrderPublishDate: String?

        public var contentStatuses: [ContentStatuses]?

        public init(
            available: Bool? = nil,
            releaseDate: String? = nil,
            preOrderEnabled: Bool? = nil,
            preOrderPublishDate: String? = nil,
            contentStatuses: [ContentStatuses]? = nil
        ) {
            self.available = available
            self.releaseDate = releaseDate
            self.preOrderEnabled = preOrderEnabled
            self.preOrderPublishDate = preOrderPublishDate
            self.contentStatuses = contentStatuses
        }

        private enum CodingKeys: String, CodingKey {
            case available
            case releaseDate
            case preOrderEnabled
            case preOrderPublishDate
            case contentStatuses
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public init(territory: Territory? = nil) {
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case territory
        }
    }
}

extension TerritoryAvailability.Attributes {
    public struct ContentStatuses: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var available: Self { Self(rawValue: "AVAILABLE") }
        public static var availableForPreorderOnDate: Self { Self(rawValue: "AVAILABLE_FOR_PREORDER_ON_DATE") }
        public static var processingToNotAvailable: Self { Self(rawValue: "PROCESSING_TO_NOT_AVAILABLE") }
        public static var processingToAvailable: Self { Self(rawValue: "PROCESSING_TO_AVAILABLE") }
        public static var processingToPreOrder: Self { Self(rawValue: "PROCESSING_TO_PRE_ORDER") }
        public static var availableForSaleUnreleasedApp: Self { Self(rawValue: "AVAILABLE_FOR_SALE_UNRELEASED_APP") }
        public static var preorderOnUnreleasedApp: Self { Self(rawValue: "PREORDER_ON_UNRELEASED_APP") }
        public static var availableForPreorder: Self { Self(rawValue: "AVAILABLE_FOR_PREORDER") }
        public static var missingRating: Self { Self(rawValue: "MISSING_RATING") }
        public static var cannotSellRestrictedRating: Self { Self(rawValue: "CANNOT_SELL_RESTRICTED_RATING") }
        public static var brazilRequiredTaxID: Self { Self(rawValue: "BRAZIL_REQUIRED_TAX_ID") }
        public static var brazilGamblingNotVerified: Self { Self(rawValue: "BRAZIL_GAMBLING_NOT_VERIFIED") }
        public static var missingGrn: Self { Self(rawValue: "MISSING_GRN") }
        public static var unverifiedGrn: Self { Self(rawValue: "UNVERIFIED_GRN") }
        public static var icpNumberInvalid: Self { Self(rawValue: "ICP_NUMBER_INVALID") }
        public static var icpNumberMissing: Self { Self(rawValue: "ICP_NUMBER_MISSING") }
        public static var traderStatusNotProvided: Self { Self(rawValue: "TRADER_STATUS_NOT_PROVIDED") }
        public static var traderStatusVerificationFailed: Self { Self(rawValue: "TRADER_STATUS_VERIFICATION_FAILED") }
        public static var traderStatusVerificationStatusMissing: Self { Self(rawValue: "TRADER_STATUS_VERIFICATION_STATUS_MISSING") }
        public static var cannotSellSeventeenPlusApps: Self { Self(rawValue: "CANNOT_SELL_SEVENTEEN_PLUS_APPS") }
        public static var cannotSellSexuallyExplicit: Self { Self(rawValue: "CANNOT_SELL_SEXUALLY_EXPLICIT") }
        public static var cannotSellNonIOSGames: Self { Self(rawValue: "CANNOT_SELL_NON_IOS_GAMES") }
        public static var cannotSellSeventeenPlusGames: Self { Self(rawValue: "CANNOT_SELL_SEVENTEEN_PLUS_GAMES") }
        public static var cannotSellCasino: Self { Self(rawValue: "CANNOT_SELL_CASINO") }
        public static var cannotSellCasinoWithoutGrac: Self { Self(rawValue: "CANNOT_SELL_CASINO_WITHOUT_GRAC") }
        public static var cannotSellCasinoWithoutAgeVerification: Self { Self(rawValue: "CANNOT_SELL_CASINO_WITHOUT_AGE_VERIFICATION") }
        public static var cannotSellAdultOnly: Self { Self(rawValue: "CANNOT_SELL_ADULT_ONLY") }
        public static var cannotSellGamblingContests: Self { Self(rawValue: "CANNOT_SELL_GAMBLING_CONTESTS") }
        public static var cannotSellGambling: Self { Self(rawValue: "CANNOT_SELL_GAMBLING") }
        public static var cannotSellContests: Self { Self(rawValue: "CANNOT_SELL_CONTESTS") }
        public static var cannotSellNineteenPlusWithoutGrac: Self { Self(rawValue: "CANNOT_SELL_NINETEEN_PLUS_WITHOUT_GRAC") }
        public static var cannotSell: Self { Self(rawValue: "CANNOT_SELL") }
        public static var cannotSellFrequentIntenseGambling: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_INTENSE_GAMBLING") }
        public static var cannotSellFrequentIntenseAlcoholTobaccoDrugs: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_INTENSE_ALCOHOL_TOBACCO_DRUGS") }
        public static var cannotSellFrequentIntenseViolence: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_INTENSE_VIOLENCE") }
        public static var cannotSellFrequentIntenseSexualContentNudity: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_INTENSE_SEXUAL_CONTENT_NUDITY") }
        public static var cannotSellInfrequentMildAlcoholTobaccoDrugs: Self { Self(rawValue: "CANNOT_SELL_INFREQUENT_MILD_ALCOHOL_TOBACCO_DRUGS") }
        public static var cannotSellInfrequentMildSexualContentNudity: Self { Self(rawValue: "CANNOT_SELL_INFREQUENT_MILD_SEXUAL_CONTENT_NUDITY") }
        public static var cannotSellFrequentIntense: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_INTENSE") }
        public static var cannotSellFrequentIntenseWithoutGrac: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_INTENSE_WITHOUT_GRAC") }
        public static var cannotSellFrequentGambling: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_GAMBLING") }
        public static var cannotSellFrequentAlcoholTobaccoDrugs: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_ALCOHOL_TOBACCO_DRUGS") }
        public static var cannotSellFrequentViolence: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_VIOLENCE") }
        public static var cannotSellFrequentSexualContentNudity: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_SEXUAL_CONTENT_NUDITY") }
        public static var cannotSellInfrequentAlcoholTobaccoDrugs: Self { Self(rawValue: "CANNOT_SELL_INFREQUENT_ALCOHOL_TOBACCO_DRUGS") }
        public static var cannotSellInfrequentSexualContentNudity: Self { Self(rawValue: "CANNOT_SELL_INFREQUENT_SEXUAL_CONTENT_NUDITY") }
        public static var cannotSellFrequent: Self { Self(rawValue: "CANNOT_SELL_FREQUENT") }
        public static var cannotSellFrequentWithoutGrac: Self { Self(rawValue: "CANNOT_SELL_FREQUENT_WITHOUT_GRAC") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension TerritoryAvailability.Relationships {
    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension TerritoryAvailability.Relationships.Territory {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension TerritoryAvailability.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
