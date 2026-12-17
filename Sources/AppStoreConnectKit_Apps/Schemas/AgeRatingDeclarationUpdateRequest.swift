import Foundation

public struct AgeRatingDeclarationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AgeRatingDeclarationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ageRatingDeclarations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .ageRatingDeclarations,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension AgeRatingDeclarationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ageRatingDeclarations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var advertising: Bool?

        public var alcoholTobaccoOrDrugUseOrReferences: AlcoholTobaccoOrDrugUseOrReferences?

        public var contests: Contests?

        public var datingAndRelationships: Bool?

        public var gambling: Bool?

        public var gamblingSimulated: GamblingSimulated?

        public var gunsOrOtherWeapons: GunsOrOtherWeapons?

        public var healthOrWellnessTopics: Bool?

        public var kidsAgeBand: KidsAgeBand?

        public var lootBox: Bool?

        public var medicalOrTreatmentInformation: MedicalOrTreatmentInformation?

        public var messagingAndChat: Bool?

        public var parentalControls: Bool?

        public var profanityOrCrudeHumor: ProfanityOrCrudeHumor?

        public var ageAssurance: Bool?

        public var sexualContentGraphicAndNudity: SexualContentGraphicAndNudity?

        public var sexualContentOrNudity: SexualContentOrNudity?

        public var sharedLocation: Bool?

        public var socialMedia: Bool?

        public var socialMediaAgeRestricted: Bool?

        public var horrorOrFearThemes: HorrorOrFearThemes?

        public var matureOrSuggestiveThemes: MatureOrSuggestiveThemes?

        public var unrestrictedWebAccess: Bool?

        public var userGeneratedContent: Bool?

        public var violenceCartoonOrFantasy: ViolenceCartoonOrFantasy?

        public var violenceRealisticProlongedGraphicOrSadistic: ViolenceRealisticProlongedGraphicOrSadistic?

        public var violenceRealistic: ViolenceRealistic?

        @available(*, deprecated)
        public var ageRatingOverride: AgeRatingOverride?

        public var ageRatingOverrideV2: AgeRatingOverrideV2?

        public var koreaAgeRatingOverride: KoreaAgeRatingOverride?

        public var gracRatingClassificationNumber: String?

        public var developerAgeRatingInfoUrl: URL?

        public init(
            advertising: Bool? = nil,
            alcoholTobaccoOrDrugUseOrReferences: AlcoholTobaccoOrDrugUseOrReferences? = nil,
            contests: Contests? = nil,
            datingAndRelationships: Bool? = nil,
            gambling: Bool? = nil,
            gamblingSimulated: GamblingSimulated? = nil,
            gunsOrOtherWeapons: GunsOrOtherWeapons? = nil,
            healthOrWellnessTopics: Bool? = nil,
            kidsAgeBand: KidsAgeBand? = nil,
            lootBox: Bool? = nil,
            medicalOrTreatmentInformation: MedicalOrTreatmentInformation? = nil,
            messagingAndChat: Bool? = nil,
            parentalControls: Bool? = nil,
            profanityOrCrudeHumor: ProfanityOrCrudeHumor? = nil,
            ageAssurance: Bool? = nil,
            sexualContentGraphicAndNudity: SexualContentGraphicAndNudity? = nil,
            sexualContentOrNudity: SexualContentOrNudity? = nil,
            sharedLocation: Bool? = nil,
            socialMedia: Bool? = nil,
            socialMediaAgeRestricted: Bool? = nil,
            horrorOrFearThemes: HorrorOrFearThemes? = nil,
            matureOrSuggestiveThemes: MatureOrSuggestiveThemes? = nil,
            unrestrictedWebAccess: Bool? = nil,
            userGeneratedContent: Bool? = nil,
            violenceCartoonOrFantasy: ViolenceCartoonOrFantasy? = nil,
            violenceRealisticProlongedGraphicOrSadistic: ViolenceRealisticProlongedGraphicOrSadistic? = nil,
            violenceRealistic: ViolenceRealistic? = nil,
            ageRatingOverride: AgeRatingOverride? = nil,
            ageRatingOverrideV2: AgeRatingOverrideV2? = nil,
            koreaAgeRatingOverride: KoreaAgeRatingOverride? = nil,
            gracRatingClassificationNumber: String? = nil,
            developerAgeRatingInfoUrl: URL? = nil
        ) {
            self.advertising = advertising
            self.alcoholTobaccoOrDrugUseOrReferences = alcoholTobaccoOrDrugUseOrReferences
            self.contests = contests
            self.datingAndRelationships = datingAndRelationships
            self.gambling = gambling
            self.gamblingSimulated = gamblingSimulated
            self.gunsOrOtherWeapons = gunsOrOtherWeapons
            self.healthOrWellnessTopics = healthOrWellnessTopics
            self.kidsAgeBand = kidsAgeBand
            self.lootBox = lootBox
            self.medicalOrTreatmentInformation = medicalOrTreatmentInformation
            self.messagingAndChat = messagingAndChat
            self.parentalControls = parentalControls
            self.profanityOrCrudeHumor = profanityOrCrudeHumor
            self.ageAssurance = ageAssurance
            self.sexualContentGraphicAndNudity = sexualContentGraphicAndNudity
            self.sexualContentOrNudity = sexualContentOrNudity
            self.sharedLocation = sharedLocation
            self.socialMedia = socialMedia
            self.socialMediaAgeRestricted = socialMediaAgeRestricted
            self.horrorOrFearThemes = horrorOrFearThemes
            self.matureOrSuggestiveThemes = matureOrSuggestiveThemes
            self.unrestrictedWebAccess = unrestrictedWebAccess
            self.userGeneratedContent = userGeneratedContent
            self.violenceCartoonOrFantasy = violenceCartoonOrFantasy
            self.violenceRealisticProlongedGraphicOrSadistic = violenceRealisticProlongedGraphicOrSadistic
            self.violenceRealistic = violenceRealistic
            self.ageRatingOverride = ageRatingOverride
            self.ageRatingOverrideV2 = ageRatingOverrideV2
            self.koreaAgeRatingOverride = koreaAgeRatingOverride
            self.gracRatingClassificationNumber = gracRatingClassificationNumber
            self.developerAgeRatingInfoUrl = developerAgeRatingInfoUrl
        }

        private enum CodingKeys: String, CodingKey {
            case advertising
            case alcoholTobaccoOrDrugUseOrReferences
            case contests
            case datingAndRelationships
            case gambling
            case gamblingSimulated
            case gunsOrOtherWeapons
            case healthOrWellnessTopics
            case kidsAgeBand
            case lootBox
            case medicalOrTreatmentInformation
            case messagingAndChat
            case parentalControls
            case profanityOrCrudeHumor
            case ageAssurance
            case sexualContentGraphicAndNudity
            case sexualContentOrNudity
            case sharedLocation
            case socialMedia
            case socialMediaAgeRestricted
            case horrorOrFearThemes
            case matureOrSuggestiveThemes
            case unrestrictedWebAccess
            case userGeneratedContent
            case violenceCartoonOrFantasy
            case violenceRealisticProlongedGraphicOrSadistic
            case violenceRealistic
            case ageRatingOverride
            case ageRatingOverrideV2
            case koreaAgeRatingOverride
            case gracRatingClassificationNumber
            case developerAgeRatingInfoUrl
        }
    }
}

extension AgeRatingDeclarationUpdateRequest.DataValue.Attributes {
    public struct AlcoholTobaccoOrDrugUseOrReferences: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Contests: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct GamblingSimulated: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct GunsOrOtherWeapons: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct MedicalOrTreatmentInformation: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ProfanityOrCrudeHumor: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct SexualContentGraphicAndNudity: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct SexualContentOrNudity: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct HorrorOrFearThemes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct MatureOrSuggestiveThemes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ViolenceCartoonOrFantasy: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ViolenceRealisticProlongedGraphicOrSadistic: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ViolenceRealistic: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var infrequentOrMild: Self { Self(rawValue: "INFREQUENT_OR_MILD") }
        public static var frequentOrIntense: Self { Self(rawValue: "FREQUENT_OR_INTENSE") }
        public static var infrequent: Self { Self(rawValue: "INFREQUENT") }
        public static var frequent: Self { Self(rawValue: "FREQUENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct AgeRatingOverride: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var ninePlus: Self { Self(rawValue: "NINE_PLUS") }
        public static var thirteenPlus: Self { Self(rawValue: "THIRTEEN_PLUS") }
        public static var sixteenPlus: Self { Self(rawValue: "SIXTEEN_PLUS") }
        public static var seventeenPlus: Self { Self(rawValue: "SEVENTEEN_PLUS") }
        public static var unrated: Self { Self(rawValue: "UNRATED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct AgeRatingOverrideV2: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var ninePlus: Self { Self(rawValue: "NINE_PLUS") }
        public static var thirteenPlus: Self { Self(rawValue: "THIRTEEN_PLUS") }
        public static var sixteenPlus: Self { Self(rawValue: "SIXTEEN_PLUS") }
        public static var eighteenPlus: Self { Self(rawValue: "EIGHTEEN_PLUS") }
        public static var unrated: Self { Self(rawValue: "UNRATED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct KoreaAgeRatingOverride: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var none: Self { Self(rawValue: "NONE") }
        public static var all: Self { Self(rawValue: "ALL") }
        public static var twelvePlus: Self { Self(rawValue: "TWELVE_PLUS") }
        public static var fifteenPlus: Self { Self(rawValue: "FIFTEEN_PLUS") }
        public static var nineteenPlus: Self { Self(rawValue: "NINETEEN_PLUS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
