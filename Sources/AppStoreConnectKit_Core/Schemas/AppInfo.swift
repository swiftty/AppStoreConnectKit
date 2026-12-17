import Foundation

public struct AppInfo: Hashable, Codable, Sendable {
    public var type: `Type` = .appInfos

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appInfos,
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

extension AppInfo {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfos
    }

    public struct Attributes: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var appStoreState: AppStoreVersionState?

        public var state: State?

        @available(*, deprecated)
        public var appStoreAgeRating: AppStoreAgeRating?

        @available(*, deprecated)
        public var australiaAgeRating: AustraliaAgeRating?

        @available(*, deprecated)
        public var brazilAgeRating: BrazilAgeRating?

        @available(*, deprecated)
        public var brazilAgeRatingV2: BrazilAgeRatingV2?

        @available(*, deprecated)
        public var franceAgeRating: FranceAgeRating?

        @available(*, deprecated)
        public var koreaAgeRating: KoreaAgeRating?

        public init(
            appStoreState: AppStoreVersionState? = nil,
            state: State? = nil,
            appStoreAgeRating: AppStoreAgeRating? = nil,
            australiaAgeRating: AustraliaAgeRating? = nil,
            brazilAgeRating: BrazilAgeRating? = nil,
            brazilAgeRatingV2: BrazilAgeRatingV2? = nil,
            franceAgeRating: FranceAgeRating? = nil,
            koreaAgeRating: KoreaAgeRating? = nil
        ) {
            self.appStoreState = appStoreState
            self.state = state
            self.appStoreAgeRating = appStoreAgeRating
            self.australiaAgeRating = australiaAgeRating
            self.brazilAgeRating = brazilAgeRating
            self.brazilAgeRatingV2 = brazilAgeRatingV2
            self.franceAgeRating = franceAgeRating
            self.koreaAgeRating = koreaAgeRating
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreState
            case state
            case appStoreAgeRating
            case australiaAgeRating
            case brazilAgeRating
            case brazilAgeRatingV2
            case franceAgeRating
            case koreaAgeRating
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var ageRatingDeclaration: AgeRatingDeclaration?

        public var appInfoLocalizations: AppInfoLocalizations?

        public var primaryCategory: PrimaryCategory?

        public var primarySubcategoryOne: PrimarySubcategoryOne?

        public var primarySubcategoryTwo: PrimarySubcategoryTwo?

        public var secondaryCategory: SecondaryCategory?

        public var secondarySubcategoryOne: SecondarySubcategoryOne?

        public var secondarySubcategoryTwo: SecondarySubcategoryTwo?

        public var territoryAgeRatings: TerritoryAgeRatings?

        public init(
            app: App? = nil,
            ageRatingDeclaration: AgeRatingDeclaration? = nil,
            appInfoLocalizations: AppInfoLocalizations? = nil,
            primaryCategory: PrimaryCategory? = nil,
            primarySubcategoryOne: PrimarySubcategoryOne? = nil,
            primarySubcategoryTwo: PrimarySubcategoryTwo? = nil,
            secondaryCategory: SecondaryCategory? = nil,
            secondarySubcategoryOne: SecondarySubcategoryOne? = nil,
            secondarySubcategoryTwo: SecondarySubcategoryTwo? = nil,
            territoryAgeRatings: TerritoryAgeRatings? = nil
        ) {
            self.app = app
            self.ageRatingDeclaration = ageRatingDeclaration
            self.appInfoLocalizations = appInfoLocalizations
            self.primaryCategory = primaryCategory
            self.primarySubcategoryOne = primarySubcategoryOne
            self.primarySubcategoryTwo = primarySubcategoryTwo
            self.secondaryCategory = secondaryCategory
            self.secondarySubcategoryOne = secondarySubcategoryOne
            self.secondarySubcategoryTwo = secondarySubcategoryTwo
            self.territoryAgeRatings = territoryAgeRatings
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case ageRatingDeclaration
            case appInfoLocalizations
            case primaryCategory
            case primarySubcategoryOne
            case primarySubcategoryTwo
            case secondaryCategory
            case secondarySubcategoryOne
            case secondarySubcategoryTwo
            case territoryAgeRatings
        }
    }
}

extension AppInfo.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var pendingRelease: Self { Self(rawValue: "PENDING_RELEASE") }
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var readyForDistribution: Self { Self(rawValue: "READY_FOR_DISTRIBUTION") }
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var replacedWithNewInfo: Self { Self(rawValue: "REPLACED_WITH_NEW_INFO") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct AustraliaAgeRating: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var fifteen: Self { Self(rawValue: "FIFTEEN") }
        public static var eighteen: Self { Self(rawValue: "EIGHTEEN") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct BrazilAgeRatingV2: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var selfRatedL: Self { Self(rawValue: "SELF_RATED_L") }
        public static var selfRatedTen: Self { Self(rawValue: "SELF_RATED_TEN") }
        public static var selfRatedTwelve: Self { Self(rawValue: "SELF_RATED_TWELVE") }
        public static var selfRatedFourteen: Self { Self(rawValue: "SELF_RATED_FOURTEEN") }
        public static var selfRatedSixteen: Self { Self(rawValue: "SELF_RATED_SIXTEEN") }
        public static var selfRatedEighteen: Self { Self(rawValue: "SELF_RATED_EIGHTEEN") }
        public static var officialL: Self { Self(rawValue: "OFFICIAL_L") }
        public static var officialTen: Self { Self(rawValue: "OFFICIAL_TEN") }
        public static var officialTwelve: Self { Self(rawValue: "OFFICIAL_TWELVE") }
        public static var officialFourteen: Self { Self(rawValue: "OFFICIAL_FOURTEEN") }
        public static var officialSixteen: Self { Self(rawValue: "OFFICIAL_SIXTEEN") }
        public static var officialEighteen: Self { Self(rawValue: "OFFICIAL_EIGHTEEN") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public enum FranceAgeRating: String, Hashable, Codable, Sendable {
        case eighteen = "EIGHTEEN"
    }

    public struct KoreaAgeRating: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var all: Self { Self(rawValue: "ALL") }
        public static var twelve: Self { Self(rawValue: "TWELVE") }
        public static var fifteen: Self { Self(rawValue: "FIFTEEN") }
        public static var nineteen: Self { Self(rawValue: "NINETEEN") }
        public static var notApplicable: Self { Self(rawValue: "NOT_APPLICABLE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppInfo.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AgeRatingDeclaration: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppInfoLocalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct PrimaryCategory: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct PrimarySubcategoryOne: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct PrimarySubcategoryTwo: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct SecondaryCategory: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct SecondarySubcategoryOne: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct SecondarySubcategoryTwo: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct TerritoryAgeRatings: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension AppInfo.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppInfo.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppInfo.Relationships.AgeRatingDeclaration {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ageRatingDeclarations

        public var id: String

        public init(
            type: `Type` = .ageRatingDeclarations,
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

extension AppInfo.Relationships.AgeRatingDeclaration.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ageRatingDeclarations
    }
}

extension AppInfo.Relationships.AppInfoLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appInfoLocalizations

        public var id: String

        public init(
            type: `Type` = .appInfoLocalizations,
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

extension AppInfo.Relationships.AppInfoLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfoLocalizations
    }
}

extension AppInfo.Relationships.PrimaryCategory {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppInfo.Relationships.PrimaryCategory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfo.Relationships.PrimarySubcategoryOne {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppInfo.Relationships.PrimarySubcategoryOne.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfo.Relationships.PrimarySubcategoryTwo {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppInfo.Relationships.PrimarySubcategoryTwo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfo.Relationships.SecondaryCategory {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppInfo.Relationships.SecondaryCategory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfo.Relationships.SecondarySubcategoryOne {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppInfo.Relationships.SecondarySubcategoryOne.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfo.Relationships.SecondarySubcategoryTwo {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppInfo.Relationships.SecondarySubcategoryTwo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}
