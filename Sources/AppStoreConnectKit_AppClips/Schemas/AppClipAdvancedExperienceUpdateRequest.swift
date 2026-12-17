import Foundation
import AppStoreConnectKit_Core

public struct AppClipAdvancedExperienceUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [AppClipAdvancedExperienceLocalizationInlineCreate]?

    public init(
        data: DataValue,
        included: [AppClipAdvancedExperienceLocalizationInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension AppClipAdvancedExperienceUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAdvancedExperiences

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .appClipAdvancedExperiences,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAdvancedExperiences
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var action: AppClipAction?

        public var isPoweredBy: Bool?

        public var place: Place?

        public var businessCategory: BusinessCategory?

        public var defaultLanguage: AppClipAdvancedExperienceLanguage?

        public var removed: Bool?

        public init(
            action: AppClipAction? = nil,
            isPoweredBy: Bool? = nil,
            place: Place? = nil,
            businessCategory: BusinessCategory? = nil,
            defaultLanguage: AppClipAdvancedExperienceLanguage? = nil,
            removed: Bool? = nil
        ) {
            self.action = action
            self.isPoweredBy = isPoweredBy
            self.place = place
            self.businessCategory = businessCategory
            self.defaultLanguage = defaultLanguage
            self.removed = removed
        }

        private enum CodingKeys: String, CodingKey {
            case action
            case isPoweredBy
            case place
            case businessCategory
            case defaultLanguage
            case removed
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClip: AppClip?

        public var headerImage: HeaderImage?

        public var localizations: Localizations?

        public init(
            appClip: AppClip? = nil,
            headerImage: HeaderImage? = nil,
            localizations: Localizations? = nil
        ) {
            self.appClip = appClip
            self.headerImage = headerImage
            self.localizations = localizations
        }

        private enum CodingKeys: String, CodingKey {
            case appClip
            case headerImage
            case localizations
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Attributes {
    public struct Place: Hashable, Codable, Sendable {
        public var placeId: String?

        public var names: [String]?

        public var mainAddress: MainAddress?

        public var displayPoint: DisplayPoint?

        public var mapAction: MapAction?

        public var relationship: Relationship?

        public var phoneNumber: PhoneNumber?

        public var homePage: String?

        public var categories: [String]?

        public init(
            placeId: String? = nil,
            names: [String]? = nil,
            mainAddress: MainAddress? = nil,
            displayPoint: DisplayPoint? = nil,
            mapAction: MapAction? = nil,
            relationship: Relationship? = nil,
            phoneNumber: PhoneNumber? = nil,
            homePage: String? = nil,
            categories: [String]? = nil
        ) {
            self.placeId = placeId
            self.names = names
            self.mainAddress = mainAddress
            self.displayPoint = displayPoint
            self.mapAction = mapAction
            self.relationship = relationship
            self.phoneNumber = phoneNumber
            self.homePage = homePage
            self.categories = categories
        }

        private enum CodingKeys: String, CodingKey {
            case placeId
            case names
            case mainAddress
            case displayPoint
            case mapAction
            case relationship
            case phoneNumber
            case homePage
            case categories
        }
    }

    public struct BusinessCategory: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var automotive: Self { Self(rawValue: "AUTOMOTIVE") }
        public static var beauty: Self { Self(rawValue: "BEAUTY") }
        public static var bikes: Self { Self(rawValue: "BIKES") }
        public static var books: Self { Self(rawValue: "BOOKS") }
        public static var casino: Self { Self(rawValue: "CASINO") }
        public static var education: Self { Self(rawValue: "EDUCATION") }
        public static var educationJapan: Self { Self(rawValue: "EDUCATION_JAPAN") }
        public static var entertainment: Self { Self(rawValue: "ENTERTAINMENT") }
        public static var evCharger: Self { Self(rawValue: "EV_CHARGER") }
        public static var financialUsd: Self { Self(rawValue: "FINANCIAL_USD") }
        public static var financialCny: Self { Self(rawValue: "FINANCIAL_CNY") }
        public static var financialGbp: Self { Self(rawValue: "FINANCIAL_GBP") }
        public static var financialJpy: Self { Self(rawValue: "FINANCIAL_JPY") }
        public static var financialEur: Self { Self(rawValue: "FINANCIAL_EUR") }
        public static var fitness: Self { Self(rawValue: "FITNESS") }
        public static var foodAndDrink: Self { Self(rawValue: "FOOD_AND_DRINK") }
        public static var gas: Self { Self(rawValue: "GAS") }
        public static var grocery: Self { Self(rawValue: "GROCERY") }
        public static var healthAndMedical: Self { Self(rawValue: "HEALTH_AND_MEDICAL") }
        public static var hotelAndTravel: Self { Self(rawValue: "HOTEL_AND_TRAVEL") }
        public static var music: Self { Self(rawValue: "MUSIC") }
        public static var parking: Self { Self(rawValue: "PARKING") }
        public static var petServices: Self { Self(rawValue: "PET_SERVICES") }
        public static var professionalServices: Self { Self(rawValue: "PROFESSIONAL_SERVICES") }
        public static var shopping: Self { Self(rawValue: "SHOPPING") }
        public static var ticketing: Self { Self(rawValue: "TICKETING") }
        public static var transit: Self { Self(rawValue: "TRANSIT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Attributes.Place {
    public struct MainAddress: Hashable, Codable, Sendable {
        public var fullAddress: String?

        public var structuredAddress: StructuredAddress?

        public init(
            fullAddress: String? = nil,
            structuredAddress: StructuredAddress? = nil
        ) {
            self.fullAddress = fullAddress
            self.structuredAddress = structuredAddress
        }

        private enum CodingKeys: String, CodingKey {
            case fullAddress
            case structuredAddress
        }
    }

    public struct DisplayPoint: Hashable, Codable, Sendable {
        public var coordinates: Coordinates?

        public var source: Source?

        public init(
            coordinates: Coordinates? = nil,
            source: Source? = nil
        ) {
            self.coordinates = coordinates
            self.source = source
        }

        private enum CodingKeys: String, CodingKey {
            case coordinates
            case source
        }
    }

    public struct MapAction: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var buyTickets: Self { Self(rawValue: "BUY_TICKETS") }
        public static var viewAvailability: Self { Self(rawValue: "VIEW_AVAILABILITY") }
        public static var viewPricing: Self { Self(rawValue: "VIEW_PRICING") }
        public static var hotelBookRoom: Self { Self(rawValue: "HOTEL_BOOK_ROOM") }
        public static var parkingReserveParking: Self { Self(rawValue: "PARKING_RESERVE_PARKING") }
        public static var restaurantJoinWaitlist: Self { Self(rawValue: "RESTAURANT_JOIN_WAITLIST") }
        public static var restaurantOrderDelivery: Self { Self(rawValue: "RESTAURANT_ORDER_DELIVERY") }
        public static var restaurantOrderFood: Self { Self(rawValue: "RESTAURANT_ORDER_FOOD") }
        public static var restaurantOrderTakeout: Self { Self(rawValue: "RESTAURANT_ORDER_TAKEOUT") }
        public static var restaurantReservation: Self { Self(rawValue: "RESTAURANT_RESERVATION") }
        public static var scheduleAppointment: Self { Self(rawValue: "SCHEDULE_APPOINTMENT") }
        public static var restaurantViewMenu: Self { Self(rawValue: "RESTAURANT_VIEW_MENU") }
        public static var theaterNowPlaying: Self { Self(rawValue: "THEATER_NOW_PLAYING") }
        public static var airlineBookTravel: Self { Self(rawValue: "AIRLINE_BOOK_TRAVEL") }
        public static var airlineCheckIn: Self { Self(rawValue: "AIRLINE_CHECK_IN") }
        public static var airlineFlightStatus: Self { Self(rawValue: "AIRLINE_FLIGHT_STATUS") }
        public static var apply: Self { Self(rawValue: "APPLY") }
        public static var book: Self { Self(rawValue: "BOOK") }
        public static var bookActivities: Self { Self(rawValue: "BOOK_ACTIVITIES") }
        public static var bookRides: Self { Self(rawValue: "BOOK_RIDES") }
        public static var bookTeetimes: Self { Self(rawValue: "BOOK_TEETIMES") }
        public static var bookTours: Self { Self(rawValue: "BOOK_TOURS") }
        public static var careers: Self { Self(rawValue: "CAREERS") }
        public static var chargeEv: Self { Self(rawValue: "CHARGE_EV") }
        public static var coupons: Self { Self(rawValue: "COUPONS") }
        public static var donate: Self { Self(rawValue: "DONATE") }
        public static var events: Self { Self(rawValue: "EVENTS") }
        public static var eventsShows: Self { Self(rawValue: "EVENTS_SHOWS") }
        public static var eventsSports: Self { Self(rawValue: "EVENTS_SPORTS") }
        public static var giftCard: Self { Self(rawValue: "GIFT_CARD") }
        public static var hotelAmenities: Self { Self(rawValue: "HOTEL_AMENITIES") }
        public static var join: Self { Self(rawValue: "JOIN") }
        public static var parkingAvailable: Self { Self(rawValue: "PARKING_AVAILABLE") }
        public static var restaurantPickup: Self { Self(rawValue: "RESTAURANT_PICKUP") }
        public static var retailServiceQuote: Self { Self(rawValue: "RETAIL_SERVICE_QUOTE") }
        public static var retailStoreDelivery: Self { Self(rawValue: "RETAIL_STORE_DELIVERY") }
        public static var retailStorePickup: Self { Self(rawValue: "RETAIL_STORE_PICKUP") }
        public static var retailStoreShop: Self { Self(rawValue: "RETAIL_STORE_SHOP") }
        public static var services: Self { Self(rawValue: "SERVICES") }
        public static var support: Self { Self(rawValue: "SUPPORT") }
        public static var payToPark: Self { Self(rawValue: "PAY_TO_PARK") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Relationship: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var owner: Self { Self(rawValue: "OWNER") }
        public static var authorized: Self { Self(rawValue: "AUTHORIZED") }
        public static var other: Self { Self(rawValue: "OTHER") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct PhoneNumber: Hashable, Codable, Sendable {
        public var number: String?

        public var type: `Type`?

        public var intent: String?

        public init(
            number: String? = nil,
            type: `Type`? = nil,
            intent: String? = nil
        ) {
            self.number = number
            self.type = type
            self.intent = intent
        }

        private enum CodingKeys: String, CodingKey {
            case number
            case type
            case intent
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Attributes.Place.MainAddress {
    public struct StructuredAddress: Hashable, Codable, Sendable {
        public var streetAddress: [String]?

        public var floor: String?

        public var neighborhood: String?

        public var locality: String?

        public var stateProvince: String?

        public var postalCode: String?

        public var countryCode: String?

        public init(
            streetAddress: [String]? = nil,
            floor: String? = nil,
            neighborhood: String? = nil,
            locality: String? = nil,
            stateProvince: String? = nil,
            postalCode: String? = nil,
            countryCode: String? = nil
        ) {
            self.streetAddress = streetAddress
            self.floor = floor
            self.neighborhood = neighborhood
            self.locality = locality
            self.stateProvince = stateProvince
            self.postalCode = postalCode
            self.countryCode = countryCode
        }

        private enum CodingKeys: String, CodingKey {
            case streetAddress
            case floor
            case neighborhood
            case locality
            case stateProvince
            case postalCode
            case countryCode
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Attributes.Place.DisplayPoint {
    public struct Coordinates: Hashable, Codable, Sendable {
        public var latitude: Double?

        public var longitude: Double?

        public init(
            latitude: Double? = nil,
            longitude: Double? = nil
        ) {
            self.latitude = latitude
            self.longitude = longitude
        }

        private enum CodingKeys: String, CodingKey {
            case latitude
            case longitude
        }
    }

    public struct Source: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var calculated: Self { Self(rawValue: "CALCULATED") }
        public static var manuallyPlaced: Self { Self(rawValue: "MANUALLY_PLACED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Attributes.Place.PhoneNumber {
    public struct `Type`: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var fax: Self { Self(rawValue: "FAX") }
        public static var landline: Self { Self(rawValue: "LANDLINE") }
        public static var mobile: Self { Self(rawValue: "MOBILE") }
        public static var tollfree: Self { Self(rawValue: "TOLLFREE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships {
    public struct AppClip: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct HeaderImage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Localizations: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships.AppClip {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClips

        public var id: String

        public init(
            type: `Type` = .appClips,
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

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships.AppClip.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClips
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships.HeaderImage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAdvancedExperienceImages

        public var id: String

        public init(
            type: `Type` = .appClipAdvancedExperienceImages,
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

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships.HeaderImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAdvancedExperienceImages
    }
}

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAdvancedExperienceLocalizations

        public var id: String

        public init(
            type: `Type` = .appClipAdvancedExperienceLocalizations,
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

extension AppClipAdvancedExperienceUpdateRequest.DataValue.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAdvancedExperienceLocalizations
    }
}
