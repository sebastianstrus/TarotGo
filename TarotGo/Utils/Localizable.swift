//
//  Localizable.swift
//  TarotGo
//
//  Centralized localization strings
//

import Foundation

nonisolated enum L10n {
    // Shadows the global `NSLocalizedString` for everything in this enum so
    // lookups use the language picked in-app rather than the system language.
    // Strings are computed (not cached) so a language switch applies immediately.
    private static func NSLocalizedString(_ key: String, value: String = "", comment: String) -> String {
        Foundation.NSLocalizedString(key, bundle: SelectedLanguage.bundle, value: value, comment: comment)
    }

    // MARK: - Common
    static var howToReadProTipLabel: String { NSLocalizedString("howToRead.proTip.label", comment: "Pro Tip:") }
    static var cancel: String { NSLocalizedString("common.cancel", comment: "Cancel button") }
    static var done: String { NSLocalizedString("common.done", comment: "Done button") }
    static var save: String { NSLocalizedString("common.save", comment: "Save button") }
    static var delete: String { NSLocalizedString("common.delete", comment: "Delete button") }
    static var edit: String { NSLocalizedString("common.edit", comment: "Edit button") }
    static var ok: String { NSLocalizedString("common.ok", comment: "OK button") }
    static var sharePDF: String { NSLocalizedString("common.sharePDF", value: "Share PDF", comment: "Share PDF button") }

    // MARK: - Destiny Matrix View
    static var destinyMatrixViewTitle: String { NSLocalizedString("destinyMatrixView.title", comment: "Destiny Matrix") }
    static var destinyMatrixViewSubtitle: String { NSLocalizedString("destinyMatrixView.subtitle", comment: "Your personal energy map") }

    // MARK: - Home

    static var homeDestinyMatrix: String { NSLocalizedString("home.destinyMatrix", comment: "Destiny Matrix") }

    static var homeCoupleDestiny: String { NSLocalizedString("home.coupleDestiny", comment: "Couple Destiny") }

    // MARK: - Destiny Matrix
    static var matrixTitle: String { NSLocalizedString("matrix.title", comment: "Destiny Matrix") }
    static var matrixSubtitle: String { NSLocalizedString("matrix.subtitle", comment: "Your Personal Energy Map") }
    static var matrixWhatIs: String { NSLocalizedString("matrix.whatIs", comment: "What is Destiny Matrix?") }
    static var matrixDescription: String { NSLocalizedString("matrix.description", comment: "Destiny Matrix is a numerology system that maps the energies of your birth date to the 22 Major Arcana cards of the Tarot. Each position reveals different aspects of your life path, talents, and purpose.") }
    static var matrixEnterBirthDate: String { NSLocalizedString("matrix.enterBirthDate", comment: "Enter Your Birth Date") }
    static var matrixCalculate: String { NSLocalizedString("matrix.calculate", comment: "Calculate Matrix") }
    static var matrixCalculateForOther: String { NSLocalizedString("matrix.calculateForOther", comment: "Calculate for someone else") }
    static var matrixYourBirthDate: String { NSLocalizedString("matrix.yourBirthDate", comment: "Your Birth Date") }

    static var matrixYourMatrix: String { NSLocalizedString("matrix.yourMatrix", comment: "Your Destiny Matrix") }
    static var matrixTapCircle: String { NSLocalizedString("matrix.tapCircle", comment: "Tap any circle to see its meaning") }
    static var matrixAssociatedCard: String { NSLocalizedString("matrix.associatedCard", comment: "Associated Tarot Card") }

    static var matrixTabDiagram: String { NSLocalizedString("matrix.tab.diagram", comment: "Diagram") }
    static var matrixTabPositions: String { NSLocalizedString("matrix.tab.positions", comment: "Positions") }
    static var matrixTabCards: String { NSLocalizedString("matrix.tab.cards", comment: "Cards") }
    static var matrixTabYearAnalysis: String { NSLocalizedString("matrix.tab.yearAnalysis", comment: "Year Analysis") }

    static var matrixViewCardDetails: String { NSLocalizedString("matrix.viewCardDetails", comment: "View Card Details") }

    // Matrix Position Names
    static var matrixCenter: String { NSLocalizedString("matrix.position.center", comment: "Center") }
    static var matrixCenterDesc: String { NSLocalizedString("matrix.position.center.desc", comment: "Your core essence and life purpose") }

    static var matrixPersonalPower: String { NSLocalizedString("matrix.position.personalPower", comment: "Personal Power") }
    static var matrixPersonalPowerDesc: String { NSLocalizedString("matrix.position.personalPower.desc", comment: "Your inner strength and personal authority") }

    static var matrixSocialRealization: String { NSLocalizedString("matrix.position.socialRealization", comment: "Social Realization") }
    static var matrixSocialRealizationDesc: String { NSLocalizedString("matrix.position.socialRealization.desc", comment: "How you express yourself in society") }

    static var matrixSpiritualDevelopment: String { NSLocalizedString("matrix.position.spiritualDevelopment", comment: "Spiritual Development") }
    static var matrixSpiritualDevelopmentDesc: String { NSLocalizedString("matrix.position.spiritualDevelopment.desc", comment: "Your spiritual path and growth") }

    static var matrixPlanetaryInfluence: String { NSLocalizedString("matrix.position.planetaryInfluence", comment: "Planetary Influence") }
    static var matrixPlanetaryInfluenceDesc: String { NSLocalizedString("matrix.position.planetaryInfluence.desc", comment: "External forces and cosmic energies affecting you") }

    static var matrixMoney: String { NSLocalizedString("matrix.position.money", comment: "Money & Abundance") }
    static var matrixMoneyDesc: String { NSLocalizedString("matrix.position.money.desc", comment: "Your relationship with material resources") }

    static var matrixRelationships: String { NSLocalizedString("matrix.position.relationships", comment: "Relationships") }
    static var matrixRelationshipsDesc: String { NSLocalizedString("matrix.position.relationships.desc", comment: "Your connection patterns with others") }

    static var matrixTalents: String { NSLocalizedString("matrix.position.talents", comment: "Talents & Gifts") }
    static var matrixTalentsDesc: String { NSLocalizedString("matrix.position.talents.desc", comment: "Your natural abilities and strengths") }

    static var matrixPurpose: String { NSLocalizedString("matrix.position.purpose", comment: "Life Purpose") }
    static var matrixPurposeDesc: String { NSLocalizedString("matrix.position.purpose.desc", comment: "Your mission and calling in life") }

    static var matrixHealth: String { NSLocalizedString("matrix.position.health", comment: "Health & Vitality") }
    static var matrixHealthDesc: String { NSLocalizedString("matrix.position.health.desc", comment: "Physical and energetic wellbeing") }

    static var matrixKarma: String { NSLocalizedString("matrix.position.karma", comment: "Karmic Path") }
    static var matrixKarmaDesc: String { NSLocalizedString("matrix.position.karma.desc", comment: "Lessons from past and what you're here to resolve") }

    static var matrixMale: String { NSLocalizedString("matrix.position.male", comment: "Masculine Energy") }
    static var matrixMaleDesc: String { NSLocalizedString("matrix.position.male.desc", comment: "Your active, yang, outward-directed energy") }

    static var matrixFemale: String { NSLocalizedString("matrix.position.female", comment: "Feminine Energy") }
    static var matrixFemaleDesc: String { NSLocalizedString("matrix.position.female.desc", comment: "Your receptive, yin, inward-directed energy") }

    static var matrixSky: String { NSLocalizedString("matrix.position.sky", comment: "Sky Line") }
    static var matrixSkyDesc: String { NSLocalizedString("matrix.position.sky.desc", comment: "Your higher aspirations and ideals") }

    static var matrixEarth: String { NSLocalizedString("matrix.position.earth", comment: "Earth Line") }
    static var matrixEarthDesc: String { NSLocalizedString("matrix.position.earth.desc", comment: "Your grounding and practical foundation") }

    static var matrixComfort: String { NSLocalizedString("matrix.position.comfort", comment: "Comfort Zone") }
    static var matrixComfortDesc: String { NSLocalizedString("matrix.position.comfort.desc", comment: "What feels natural and easy for you") }

    static var matrixPast: String { NSLocalizedString("matrix.position.past", comment: "Past Influence") }
    static var matrixPastDesc: String { NSLocalizedString("matrix.position.past.desc", comment: "Energies from your past shaping the present") }

    static var matrixPresent: String { NSLocalizedString("matrix.position.present", comment: "Present Moment") }
    static var matrixPresentDesc: String { NSLocalizedString("matrix.position.present.desc", comment: "Your current life situation and focus") }

    static var matrixFuture: String { NSLocalizedString("matrix.position.future", comment: "Future Potential") }
    static var matrixFutureDesc: String { NSLocalizedString("matrix.position.future.desc", comment: "Where your energy is headed") }

    // MARK: - Couple Matrix
    static var coupleMatrixTitle: String { NSLocalizedString("coupleMatrix.title", comment: "Couple Matrix") }
    static var coupleMatrixSubtitle: String { NSLocalizedString("coupleMatrix.subtitle", comment: "Map the shared energies of two souls") }
    static var coupleMatrixWhatIs: String { NSLocalizedString("coupleMatrix.whatIs", comment: "What is the Couple Matrix?") }
    static var coupleMatrixDescription: String { NSLocalizedString("coupleMatrix.description", comment: "The Couple Matrix combines the birth energies of two partners using the 22 Major Arcana to reveal the heart, karma, and purpose of your union.") }
    static var coupleMatrixYourBirthDate: String { NSLocalizedString("coupleMatrix.yourBirthDate", comment: "Your Birth Date") }
    static var coupleMatrixUseMyBirthDate: String { NSLocalizedString("coupleMatrix.useMyBirthDate", comment: "Use my saved birth date") }
    static var coupleMatrixEnterPartnerABirthDate: String { NSLocalizedString("coupleMatrix.enterPartnerABirthDate", comment: "Enter Partner A's Birth Date") }
    static var coupleMatrixEnterPartnerBBirthDate: String { NSLocalizedString("coupleMatrix.enterPartnerBBirthDate", comment: "Enter Partner B's Birth Date") }
    static var coupleMatrixCalculate: String { NSLocalizedString("coupleMatrix.calculate", comment: "Calculate Couple Matrix") }
    static var coupleMatrixYourMatrix: String { NSLocalizedString("coupleMatrix.yourMatrix", comment: "Your Couple Matrix") }

    // Couple Matrix Position Names
    static var coupleMatrixPartnerA: String { NSLocalizedString("coupleMatrix.position.partnerA", comment: "Partner A") }
    static var coupleMatrixPartnerADesc: String { NSLocalizedString("coupleMatrix.position.partnerA.desc", comment: "The core energy of the first partner") }

    static var coupleMatrixPartnerB: String { NSLocalizedString("coupleMatrix.position.partnerB", comment: "Partner B") }
    static var coupleMatrixPartnerBDesc: String { NSLocalizedString("coupleMatrix.position.partnerB.desc", comment: "The core energy of the second partner") }

    static var coupleMatrixUnion: String { NSLocalizedString("coupleMatrix.position.union", comment: "Union") }
    static var coupleMatrixUnionDesc: String { NSLocalizedString("coupleMatrix.position.union.desc", comment: "The combined essence at the heart of your relationship") }

    static var coupleMatrixLove: String { NSLocalizedString("coupleMatrix.position.love", comment: "Love Line") }
    static var coupleMatrixLoveDesc: String { NSLocalizedString("coupleMatrix.position.love.desc", comment: "How affection flows between the two of you") }

    static var coupleMatrixKarma: String { NSLocalizedString("coupleMatrix.position.karma", comment: "Shared Karma") }
    static var coupleMatrixKarmaDesc: String { NSLocalizedString("coupleMatrix.position.karma.desc", comment: "Lessons your souls have come together to resolve") }

    static var coupleMatrixMoney: String { NSLocalizedString("coupleMatrix.position.money", comment: "Shared Abundance") }
    static var coupleMatrixMoneyDesc: String { NSLocalizedString("coupleMatrix.position.money.desc", comment: "Material harmony you create together") }

    static var coupleMatrixSexuality: String { NSLocalizedString("coupleMatrix.position.sexuality", comment: "Passion") }
    static var coupleMatrixSexualityDesc: String { NSLocalizedString("coupleMatrix.position.sexuality.desc", comment: "The intimate energy and chemistry you share") }

    static var coupleMatrixChildren: String { NSLocalizedString("coupleMatrix.position.children", comment: "Creative Legacy") }
    static var coupleMatrixChildrenDesc: String { NSLocalizedString("coupleMatrix.position.children.desc", comment: "Children, projects, and the legacy you build together") }

    static var coupleMatrixPurpose: String { NSLocalizedString("coupleMatrix.position.purpose", comment: "Purpose of the Union") }
    static var coupleMatrixPurposeDesc: String { NSLocalizedString("coupleMatrix.position.purpose.desc", comment: "What this relationship is here to fulfill") }

    static var coupleMatrixHealth: String { NSLocalizedString("coupleMatrix.position.health", comment: "Vitality") }
    static var coupleMatrixHealthDesc: String { NSLocalizedString("coupleMatrix.position.health.desc", comment: "The living energy that sustains your bond") }

    static var coupleMatrixYearsTogether: String { NSLocalizedString("coupleMatrix.yearsTogether", comment: "Years Together") }
    static var coupleMatrixCurrentYearEnergy: String { NSLocalizedString("coupleMatrix.currentYearEnergy", comment: "Current Year Energy") }
    static var coupleMatrixYearEnergy: String { NSLocalizedString("coupleMatrix.yearEnergy", comment: "Year Energy") }
    static var coupleMatrixEnergyForYear: String { NSLocalizedString("coupleMatrix.energyForYear", comment: "Energy for this year") }

    // MARK: - Destiny Matrix History
    static var matrixHistoryTitle: String { NSLocalizedString("matrixHistory.title", comment: "Saved Matrices") }
    static var matrixHistoryEmpty: String { NSLocalizedString("matrixHistory.empty", comment: "No saved matrices yet") }
    static var matrixHistoryEmptyDesc: String { NSLocalizedString("matrixHistory.empty.desc", comment: "Your saved Destiny Matrices will appear here") }
    static var matrixHistoryDeleteAlert: String { NSLocalizedString("matrixHistory.deleteAlert", comment: "Delete Matrix") }
    static var matrixHistoryDeleteMessage: String { NSLocalizedString("matrixHistory.deleteMessage", comment: "Are you sure you want to delete this saved matrix? This action cannot be undone.") }
    static var matrixHistoryDelete: String { NSLocalizedString("matrixHistory.delete", comment: "Delete Matrix") }
    static var matrixHistorySavedOn: String { NSLocalizedString("matrixHistory.savedOn", comment: "Saved on") }
    static var matrixHistoryFilterAll: String { NSLocalizedString("matrixHistory.filter.all", comment: "All") }
    static var matrixHistoryFilterSingle: String { NSLocalizedString("matrixHistory.filter.single", comment: "Single") }
    static var matrixHistoryFilterCouple: String { NSLocalizedString("matrixHistory.filter.couple", comment: "Couple") }
    static var homeMatrixHistory: String { NSLocalizedString("home.matrixHistory", comment: "Saved Matrices") }

    // MARK: - Splash Screen
    static var splashJourneyBegins: String { NSLocalizedString("splash.journeyBegins", comment: "Your Journey Begins") }

    // MARK: - Summary
    static var summaryReflections: String { NSLocalizedString("summary.reflections", comment: "Your Reflections") }

    // MARK: - PDF Export
    static var pdfDownloadOnAppStore: String { NSLocalizedString("pdf.downloadOnAppStore", comment: "Download TarotGo on the App Store:") }

    // MARK: - PDF Export - Destiny Matrix
    static var pdfMatrixTitle: String { NSLocalizedString("pdf.matrix.title", comment: "Your Destiny Matrix") }
    static var pdfMatrixBirthDate: String { NSLocalizedString("pdf.matrix.birthDate", comment: "Birth Date:") }
    static var pdfMatrixSavedOn: String { NSLocalizedString("pdf.matrix.savedOn", comment: "Saved on:") }
    static var pdfMatrixCoreEssence: String { NSLocalizedString("pdf.matrix.coreEssence", comment: "Core Essence") }
    static var pdfMatrixKeyPositions: String { NSLocalizedString("pdf.matrix.keyPositions", comment: "Key Positions") }
    static var pdfMatrixCurrentYear: String { NSLocalizedString("pdf.matrix.currentYear", comment: "Current Year Energy") }
    static var pdfMatrixEnergy: String { NSLocalizedString("pdf.matrix.energy", comment: "Energy:") }
    static var pdfMatrixYear: String { NSLocalizedString("pdf.matrix.year", comment: "Year") }
    static var pdfMatrixAge: String { NSLocalizedString("pdf.matrix.age", comment: "Age") }
    static var pdfMatrixLifeTimeline: String { NSLocalizedString("pdf.matrix.lifeTimeline", comment: "Life Timeline") }
    static var pdfMatrixYears: String { NSLocalizedString("pdf.matrix.years", comment: "years") }
    static var pdfMatrixCurrentYearDesc: String { NSLocalizedString("pdf.matrix.currentYearDesc", comment: "Your guiding energy this year, shaping the themes, lessons and opportunities woven into your path.") }
    static var pdfMatrixEnergyLegend: String { NSLocalizedString("pdf.matrix.energyLegend", comment: "Energy Legend") }
    static var pdfMatrixEnergyLegendIntro: String { NSLocalizedString("pdf.matrix.energyLegendIntro", comment: "Every circle in your timeline carries a number from 1 to 22 — each tied to a Major Arcana card. Use this legend as a quick guide to the essence each number holds.") }

    // MARK: - PDF Export - Couple Matrix
    static var pdfCoupleMatrixTitle: String { NSLocalizedString("pdf.coupleMatrix.title", comment: "Your Couple Matrix") }
    static var pdfCoupleMatrixHeartOfUnion: String { NSLocalizedString("pdf.coupleMatrix.heartOfUnion", comment: "Heart of Union") }
    static var pdfCoupleMatrixPartnerEnergies: String { NSLocalizedString("pdf.coupleMatrix.partnerEnergies", comment: "Partner Energies") }
    static var pdfCoupleMatrixSharedAspects: String { NSLocalizedString("pdf.coupleMatrix.sharedAspects", comment: "Shared Aspects") }
    static var pdfCoupleMatrixYearsTimeline: String { NSLocalizedString("pdf.coupleMatrix.yearsTimeline", comment: "Years Together Timeline") }
    static var pdfCoupleMatrixCurrentYearDesc: String { NSLocalizedString("pdf.coupleMatrix.currentYearDesc", comment: "The guiding energy of your union this year, shaping the lessons and opportunities woven into your shared path.") }

    // MARK: - History
    static var historyNoReflections: String { NSLocalizedString("history.noReflections", comment: "No reflections added") }

    // MARK: - Settings
    static var settingsTitle: String { NSLocalizedString("settings.title", comment: "Settings") }
    static var settingsSound: String { NSLocalizedString("settings.sound", comment: "Sound") }
    static var settingsSoundEnabled: String { NSLocalizedString("settings.soundEnabled", comment: "Sound Effects") }
    static var settingsSoundEnabledDesc: String { NSLocalizedString("settings.soundEnabled.desc", comment: "Play sound effects throughout the app") }
    static var settingsAbout: String { NSLocalizedString("settings.about", comment: "About") }
    static var settingsVersion: String { NSLocalizedString("settings.version", comment: "Version") }
    static var settingsLanguage: String { NSLocalizedString("settings.language", comment: "Language") }
    static var settingsLanguageSelection: String { NSLocalizedString("settings.languageSelection", comment: "Language Selection") }

    static var settingsRateApp: String { NSLocalizedString("settings.rateApp", comment: "Rate TarotGo") }
    static var settingsRateAppDesc: String { NSLocalizedString("settings.rateAppDesc", comment: "Loving TarotGo? Leave a review on the App Store - it helps other seekers find us.") }
    static var settingsRateAppHeader: String { NSLocalizedString("settings.rateAppHeader", comment: "Support") }
    static var settingsLegal: String { NSLocalizedString("settings.legal", comment: "Legal") }
    static var settingsPrivacyPolicy: String { NSLocalizedString("settings.privacyPolicy", comment: "Privacy Policy") }
    static var settingsTermsOfService: String { NSLocalizedString("settings.termsOfService", comment: "Terms of Service") }

    // Premium subscription status
    static var settingsPremiumHeader: String { NSLocalizedString("settings.premium.header", comment: "Premium section header in settings") }
    static var settingsPremiumActive: String { NSLocalizedString("settings.premium.active", comment: "Premium Active status text") }
    static var settingsPremiumManage: String { NSLocalizedString("settings.premium.manage", comment: "Manage Subscription row") }
    static var settingsPremiumPlanYearly: String { NSLocalizedString("settings.premium.plan.yearly", comment: "Yearly plan label") }
    static var settingsPremiumPlanMonthly: String { NSLocalizedString("settings.premium.plan.monthly", comment: "Monthly plan label") }

    // Birth Date Settings
    static var settingsPersonalization: String { NSLocalizedString("settings.personalization", comment: "Personalization") }
    static var settingsBirthDate: String { NSLocalizedString("settings.birthDate", comment: "Birth Date") }
    static var settingsChange: String { NSLocalizedString("settings.change", comment: "Change") }
    static var settingsAddBirthDate: String { NSLocalizedString("settings.addBirthDate", comment: "Add Birth Date") }
    static var settingsAddBirthDateDesc: String { NSLocalizedString("settings.addBirthDate.desc", comment: "Personalize your readings with astrology") }
    static var settingsBirthDateFooter: String { NSLocalizedString("settings.birthDate.footer", comment: "Your birth date enables a personalized card of the day, the Destiny Matrix, and astrological insights. It's stored locally and never shared.") }

    static var skip: String { NSLocalizedString("common.skip", comment: "Skip") }

    // Birth Date Input
    static var birthDateInputTitle: String { NSLocalizedString("birthDateInput.title", comment: "Your Birth Date") }
    static var birthDateInputDescription: String { NSLocalizedString("birthDateInput.description", comment: "Enter your birth date to unlock personalized daily cards, Destiny Matrix, and astrological insights") }
    static var birthDateInputSelectDate: String { NSLocalizedString("birthDateInput.selectDate", comment: "Select Your Birth Date") }
    static var birthDateInputLifePath: String { NSLocalizedString("birthDateInput.lifePath", comment: "Life Path") }
    static var birthDateInputNumerology: String { NSLocalizedString("birthDateInput.numerology", comment: "Numerology") }
    static var birthDateInputPrivacy: String { NSLocalizedString("birthDateInput.privacy", comment: "Your birth date is stored securely on your device and never shared") }

    // MARK: - Arcana
    static var dictionaryKeywords: String { NSLocalizedString("dictionary.keywords", comment: "Keywords") }

    // Main Learn Destiny Matrix View
    static var homeLearnDestinyMatrix: String { NSLocalizedString("home.learnDestinyMatrix", comment: "Learn Matrix") }

    static var learnDestinyMatrixTitle: String { NSLocalizedString("learnDestinyMatrix.title", comment: "Learn Destiny Matrix") }
    static var learnDestinyMatrixSubtitle: String { NSLocalizedString("learnDestinyMatrix.subtitle", comment: "Decode the blueprint of your soul") }

    // Learn Options
    static var learnDestinyMatrixHistoryTitle: String { NSLocalizedString("learnDestinyMatrix.history.title", comment: "History of the Matrix") }
    static var learnDestinyMatrixHistorySubtitle: String { NSLocalizedString("learnDestinyMatrix.history.subtitle", comment: "Origins and evolution") }

    static var learnDestinyMatrixBasicMeaningsTitle: String { NSLocalizedString("learnDestinyMatrix.basicMeanings.title", comment: "The 22 Energies") }
    static var learnDestinyMatrixBasicMeaningsSubtitle: String { NSLocalizedString("learnDestinyMatrix.basicMeanings.subtitle", comment: "Archetypes and meanings") }

    static var learnDestinyMatrixHowToReadTitle: String { NSLocalizedString("learnDestinyMatrix.howToRead.title", comment: "How to Read Your Matrix") }
    static var learnDestinyMatrixHowToReadSubtitle: String { NSLocalizedString("learnDestinyMatrix.howToRead.subtitle", comment: "Map your personal chart") }

    static var learnDestinyMatrixMindTitle: String { NSLocalizedString("learnDestinyMatrix.mind.title", comment: "Matrix & Mind") }
    static var learnDestinyMatrixMindSubtitle: String { NSLocalizedString("learnDestinyMatrix.mind.subtitle", comment: "Self-reflection tool") }

    static var learnDestinyMatrixFaqTitle: String { NSLocalizedString("learnDestinyMatrix.faq.title", comment: "FAQ") }
    static var learnDestinyMatrixFaqSubtitle: String { NSLocalizedString("learnDestinyMatrix.faq.subtitle", comment: "Common questions") }

    // History of Destiny Matrix View
    static var historyOfMatrixTitle: String { NSLocalizedString("historyOfMatrix.title", comment: "History of the Destiny Matrix") }
    static var historyOfMatrixSubtitle: String { NSLocalizedString("historyOfMatrix.subtitle", comment: "Ancient Wisdom, Modern System") }
    static var historyOfMatrixIntro: String { NSLocalizedString("historyOfMatrix.intro", comment: "The Destiny Matrix is a contemporary spiritual system that blends ancient wisdom traditions—numerology, the Major Arcana of the Tarot, and Eastern energy practices—into a single personal chart calculated from your date of birth.") }

    static var historyOfMatrixRootsTitle: String { NSLocalizedString("historyOfMatrix.roots.title", comment: "Ancient Roots") }
    static var historyOfMatrixRootsIntro: String { NSLocalizedString("historyOfMatrix.roots.intro", comment: "Though the Matrix itself is a modern system, every part of it draws from traditions that span thousands of years.") }

    static var historyOfMatrixNumerologyTitle: String { NSLocalizedString("historyOfMatrix.numerology.title", comment: "Pythagorean Numerology") }
    static var historyOfMatrixNumerologyText: String { NSLocalizedString("historyOfMatrix.numerology.text", comment: "The mathematical backbone of the Matrix comes from Pythagorean numerology (6th century BCE), which taught that numbers carry archetypal vibrations and that a birth date reveals a soul's blueprint.") }

    static var historyOfMatrixTarotTitle: String { NSLocalizedString("historyOfMatrix.tarot.title", comment: "Tarot's Major Arcana") }
    static var historyOfMatrixTarotText: String { NSLocalizedString("historyOfMatrix.tarot.text", comment: "The 22 energies of the Matrix correspond directly to the 22 Major Arcana of the Tarot—archetypes refined in Renaissance Europe to describe every stage of the human journey from The Fool to The World.") }

    static var historyOfMatrixChakraTitle: String { NSLocalizedString("historyOfMatrix.chakra.title", comment: "Vedic Chakra System") }
    static var historyOfMatrixChakraText: String { NSLocalizedString("historyOfMatrix.chakra.text", comment: "From the Indian Vedic tradition, the Matrix borrows the seven-chakra model used to describe how life energy flows through key centers in the human body, from material survival to higher spiritual awareness.") }

    static var historyOfMatrixModernTitle: String { NSLocalizedString("historyOfMatrix.modern.title", comment: "Modern Formulation") }
    static var historyOfMatrixModernIntro: String { NSLocalizedString("historyOfMatrix.modern.intro", comment: "The system as practiced today took shape in the early 21st century, drawing the older traditions together into one diagram.") }

    static var historyOfMatrixLadiniTitle: String { NSLocalizedString("historyOfMatrix.ladini.title", comment: "Natalia Ladini") }
    static var historyOfMatrixLadiniText: String { NSLocalizedString("historyOfMatrix.ladini.text", comment: "Russian researcher Natalia Ladini is credited with systematizing the modern Destiny Matrix in the 2000s, mapping the 22 archetypes onto a precise octagonal diagram derived from the birth date.") }

    static var historyOfMatrixGlobalTitle: String { NSLocalizedString("historyOfMatrix.global.title", comment: "Global Spread") }
    static var historyOfMatrixGlobalText: String { NSLocalizedString("historyOfMatrix.global.text", comment: "From Eastern Europe, the Matrix has spread worldwide, embraced by coaches, healers, and self-development practitioners as a practical tool for archetypal self-discovery.") }

    // History Timeline
    static var historyOfMatrixTimelineTitle: String { NSLocalizedString("historyOfMatrix.timeline.title", comment: "Timeline") }
    static var historyOfMatrixTimelineEraHeader: String { NSLocalizedString("historyOfMatrix.timeline.era", comment: "Era") }
    static var historyOfMatrixTimelineMilestoneHeader: String { NSLocalizedString("historyOfMatrix.timeline.milestone", comment: "Milestone") }

    static var historyOfMatrixTimelineEra1: String { NSLocalizedString("historyOfMatrix.timeline.era1", comment: "6th c. BCE") }
    static var historyOfMatrixTimelineMilestone1: String { NSLocalizedString("historyOfMatrix.timeline.milestone1", comment: "Pythagoras teaches that numbers express the divine order of the cosmos.") }

    static var historyOfMatrixTimelineEra2: String { NSLocalizedString("historyOfMatrix.timeline.era2", comment: "Ancient India") }
    static var historyOfMatrixTimelineMilestone2: String { NSLocalizedString("historyOfMatrix.timeline.milestone2", comment: "Vedic texts describe the seven chakras as centers of life energy.") }

    static var historyOfMatrixTimelineEra3: String { NSLocalizedString("historyOfMatrix.timeline.era3", comment: "15th century") }
    static var historyOfMatrixTimelineMilestone3: String { NSLocalizedString("historyOfMatrix.timeline.milestone3", comment: "The Major Arcana of the Tarot is shaped in Renaissance Italy.") }

    static var historyOfMatrixTimelineEra4: String { NSLocalizedString("historyOfMatrix.timeline.era4", comment: "20th century") }
    static var historyOfMatrixTimelineMilestone4: String { NSLocalizedString("historyOfMatrix.timeline.milestone4", comment: "Jungian archetype theory revives interest in symbolic self-knowledge.") }

    static var historyOfMatrixTimelineEra5: String { NSLocalizedString("historyOfMatrix.timeline.era5", comment: "2000s") }
    static var historyOfMatrixTimelineMilestone5: String { NSLocalizedString("historyOfMatrix.timeline.milestone5", comment: "Natalia Ladini systematizes the modern Destiny Matrix.") }

    // Matrix Basic Meanings View
    static var matrixBasicMeaningsTitle: String { NSLocalizedString("matrixBasicMeanings.title", comment: "The 22 Energies") }
    static var matrixBasicMeaningsSubtitle: String { NSLocalizedString("matrixBasicMeanings.subtitle", comment: "Archetypes of the Matrix") }
    static var matrixBasicMeaningsIntro: String { NSLocalizedString("matrixBasicMeanings.intro", comment: "Every position in the Destiny Matrix is filled by one of 22 universal energies. Each energy carries a gift to develop and a shadow to integrate. These archetypes correspond to the 22 Major Arcana of the Tarot.") }
    static var matrixBasicMeaningsListTitle: String { NSLocalizedString("matrixBasicMeanings.list.title", comment: "The 22 Archetypes") }
    static var matrixBasicMeaningsLightLabel: String { NSLocalizedString("matrixBasicMeanings.light.label", comment: "Light") }
    static var matrixBasicMeaningsShadowLabel: String { NSLocalizedString("matrixBasicMeanings.shadow.label", comment: "Shadow") }

    // 22 Energies — name, light, shadow
    static var matrixEnergy1Name: String { NSLocalizedString("matrixEnergy.1.name", comment: "1 — The Magician") }
    static var matrixEnergy1Light: String { NSLocalizedString("matrixEnergy.1.light", comment: "Initiative, willpower, focused action, mastery of skills.") }
    static var matrixEnergy1Shadow: String { NSLocalizedString("matrixEnergy.1.shadow", comment: "Manipulation, scattered energy, ego-driven choices.") }

    static var matrixEnergy2Name: String { NSLocalizedString("matrixEnergy.2.name", comment: "2 — The High Priestess") }
    static var matrixEnergy2Light: String { NSLocalizedString("matrixEnergy.2.light", comment: "Intuition, inner wisdom, calm depth, sacred knowledge.") }
    static var matrixEnergy2Shadow: String { NSLocalizedString("matrixEnergy.2.shadow", comment: "Coldness, secrecy, withdrawal from life.") }

    static var matrixEnergy3Name: String { NSLocalizedString("matrixEnergy.3.name", comment: "3 — The Empress") }
    static var matrixEnergy3Light: String { NSLocalizedString("matrixEnergy.3.light", comment: "Creativity, abundance, nurturing love, sensual joy.") }
    static var matrixEnergy3Shadow: String { NSLocalizedString("matrixEnergy.3.shadow", comment: "Possessiveness, dependency, smothering care.") }

    static var matrixEnergy4Name: String { NSLocalizedString("matrixEnergy.4.name", comment: "4 — The Emperor") }
    static var matrixEnergy4Light: String { NSLocalizedString("matrixEnergy.4.light", comment: "Leadership, structure, stability, mastery of resources.") }
    static var matrixEnergy4Shadow: String { NSLocalizedString("matrixEnergy.4.shadow", comment: "Tyranny, rigidity, need to control everything.") }

    static var matrixEnergy5Name: String { NSLocalizedString("matrixEnergy.5.name", comment: "5 — The Hierophant") }
    static var matrixEnergy5Light: String { NSLocalizedString("matrixEnergy.5.light", comment: "Teaching, tradition, wisdom transmitted to others.") }
    static var matrixEnergy5Shadow: String { NSLocalizedString("matrixEnergy.5.shadow", comment: "Dogmatism, conformity, fear of new ideas.") }

    static var matrixEnergy6Name: String { NSLocalizedString("matrixEnergy.6.name", comment: "6 — The Lovers") }
    static var matrixEnergy6Light: String { NSLocalizedString("matrixEnergy.6.light", comment: "Conscious choice, alignment of values, soulful partnership.") }
    static var matrixEnergy6Shadow: String { NSLocalizedString("matrixEnergy.6.shadow", comment: "Indecision, codependency, divided heart.") }

    static var matrixEnergy7Name: String { NSLocalizedString("matrixEnergy.7.name", comment: "7 — The Chariot") }
    static var matrixEnergy7Light: String { NSLocalizedString("matrixEnergy.7.light", comment: "Willpower, discipline, victory through focused effort.") }
    static var matrixEnergy7Shadow: String { NSLocalizedString("matrixEnergy.7.shadow", comment: "Aggression, ego conflict, overdrive.") }

    static var matrixEnergy8Name: String { NSLocalizedString("matrixEnergy.8.name", comment: "8 — Justice") }
    static var matrixEnergy8Light: String { NSLocalizedString("matrixEnergy.8.light", comment: "Fairness, balance, honest decisions, karmic harmony.") }
    static var matrixEnergy8Shadow: String { NSLocalizedString("matrixEnergy.8.shadow", comment: "Harsh judgment, score-keeping, cold detachment.") }

    static var matrixEnergy9Name: String { NSLocalizedString("matrixEnergy.9.name", comment: "9 — The Hermit") }
    static var matrixEnergy9Light: String { NSLocalizedString("matrixEnergy.9.light", comment: "Inner search, solitude as gift, mentorship, deep wisdom.") }
    static var matrixEnergy9Shadow: String { NSLocalizedString("matrixEnergy.9.shadow", comment: "Isolation, avoidance of intimacy, loneliness.") }

    static var matrixEnergy10Name: String { NSLocalizedString("matrixEnergy.10.name", comment: "10 — Wheel of Fortune") }
    static var matrixEnergy10Light: String { NSLocalizedString("matrixEnergy.10.light", comment: "Trust in cycles, lucky timing, faith in the flow of life.") }
    static var matrixEnergy10Shadow: String { NSLocalizedString("matrixEnergy.10.shadow", comment: "Passivity, gambling on chance, blaming fate.") }

    static var matrixEnergy11Name: String { NSLocalizedString("matrixEnergy.11.name", comment: "11 — Strength") }
    static var matrixEnergy11Light: String { NSLocalizedString("matrixEnergy.11.light", comment: "Courage, gentle power, mastery of impulses, inner calm.") }
    static var matrixEnergy11Shadow: String { NSLocalizedString("matrixEnergy.11.shadow", comment: "Brutality, suppressed anger, raw force.") }

    static var matrixEnergy12Name: String { NSLocalizedString("matrixEnergy.12.name", comment: "12 — The Hanged Man") }
    static var matrixEnergy12Light: String { NSLocalizedString("matrixEnergy.12.light", comment: "Sacrifice for growth, surrender, fresh perspective.") }
    static var matrixEnergy12Shadow: String { NSLocalizedString("matrixEnergy.12.shadow", comment: "Victimhood, stagnation, martyr complex.") }

    static var matrixEnergy13Name: String { NSLocalizedString("matrixEnergy.13.name", comment: "13 — Death (Transformation)") }
    static var matrixEnergy13Light: String { NSLocalizedString("matrixEnergy.13.light", comment: "Endings that bring renewal, deep transformation, rebirth.") }
    static var matrixEnergy13Shadow: String { NSLocalizedString("matrixEnergy.13.shadow", comment: "Clinging to the past, fear of letting go.") }

    static var matrixEnergy14Name: String { NSLocalizedString("matrixEnergy.14.name", comment: "14 — Temperance") }
    static var matrixEnergy14Light: String { NSLocalizedString("matrixEnergy.14.light", comment: "Integration, healing, balance of opposites, harmony.") }
    static var matrixEnergy14Shadow: String { NSLocalizedString("matrixEnergy.14.shadow", comment: "Extremes, imbalance, impatience with process.") }

    static var matrixEnergy15Name: String { NSLocalizedString("matrixEnergy.15.name", comment: "15 — The Devil") }
    static var matrixEnergy15Light: String { NSLocalizedString("matrixEnergy.15.light", comment: "Magnetism, sensual aliveness, healthy material drive.") }
    static var matrixEnergy15Shadow: String { NSLocalizedString("matrixEnergy.15.shadow", comment: "Addiction, attachment, shadow appetites, manipulation.") }

    static var matrixEnergy16Name: String { NSLocalizedString("matrixEnergy.16.name", comment: "16 — The Tower") }
    static var matrixEnergy16Light: String { NSLocalizedString("matrixEnergy.16.light", comment: "Sudden breakthroughs, liberation from false structures.") }
    static var matrixEnergy16Shadow: String { NSLocalizedString("matrixEnergy.16.shadow", comment: "Crisis, destruction, ego collapse, abrupt loss.") }

    static var matrixEnergy17Name: String { NSLocalizedString("matrixEnergy.17.name", comment: "17 — The Star") }
    static var matrixEnergy17Light: String { NSLocalizedString("matrixEnergy.17.light", comment: "Hope, inspiration, talent, healing radiance.") }
    static var matrixEnergy17Shadow: String { NSLocalizedString("matrixEnergy.17.shadow", comment: "Idealization, escapism, disconnect from reality.") }

    static var matrixEnergy18Name: String { NSLocalizedString("matrixEnergy.18.name", comment: "18 — The Moon") }
    static var matrixEnergy18Light: String { NSLocalizedString("matrixEnergy.18.light", comment: "Dreams, deep intuition, contact with the subconscious.") }
    static var matrixEnergy18Shadow: String { NSLocalizedString("matrixEnergy.18.shadow", comment: "Illusion, fear, anxiety, hidden enemies of the mind.") }

    static var matrixEnergy19Name: String { NSLocalizedString("matrixEnergy.19.name", comment: "19 — The Sun") }
    static var matrixEnergy19Light: String { NSLocalizedString("matrixEnergy.19.light", comment: "Joy, vitality, success, radiant self-expression.") }
    static var matrixEnergy19Shadow: String { NSLocalizedString("matrixEnergy.19.shadow", comment: "Ego inflation, burnout, demand for constant praise.") }

    static var matrixEnergy20Name: String { NSLocalizedString("matrixEnergy.20.name", comment: "20 — Judgment") }
    static var matrixEnergy20Light: String { NSLocalizedString("matrixEnergy.20.light", comment: "Calling, awakening, hearing your life's purpose.") }
    static var matrixEnergy20Shadow: String { NSLocalizedString("matrixEnergy.20.shadow", comment: "Self-judgment, guilt, fear of being seen.") }

    static var matrixEnergy21Name: String { NSLocalizedString("matrixEnergy.21.name", comment: "21 — The World") }
    static var matrixEnergy21Light: String { NSLocalizedString("matrixEnergy.21.light", comment: "Completion, integration, wholeness, mastery of a cycle.") }
    static var matrixEnergy21Shadow: String { NSLocalizedString("matrixEnergy.21.shadow", comment: "Stagnation in comfort, fear of the next chapter.") }

    static var matrixEnergy22Name: String { NSLocalizedString("matrixEnergy.22.name", comment: "22 — The Fool") }
    static var matrixEnergy22Light: String { NSLocalizedString("matrixEnergy.22.light", comment: "Freedom, openness, fearless new beginnings, trust.") }
    static var matrixEnergy22Shadow: String { NSLocalizedString("matrixEnergy.22.shadow", comment: "Irresponsibility, naivety, scattered direction.") }

    // How To Read Matrix View
    static var howToReadMatrixTitle: String { NSLocalizedString("howToReadMatrix.title", comment: "How to Read Your Matrix") }

    static var howToReadMatrixStep1Title: String { NSLocalizedString("howToReadMatrix.step1.title", comment: "Calculate Your Chart") }
    static var howToReadMatrixStep1Intro: String { NSLocalizedString("howToReadMatrix.step1.intro", comment: "Your Matrix is built from your date of birth—day, month, and year. Each part is reduced to a single energy between 1 and 22, then combined to fill every position on the diagram.") }
    static var howToReadMatrixStep1Bullet1Title: String { NSLocalizedString("howToReadMatrix.step1.bullet1.title", comment: "Enter Birth Date") }
    static var howToReadMatrixStep1Bullet1Text: String { NSLocalizedString("howToReadMatrix.step1.bullet1.text", comment: "Use your exact birth date. The system handles the math for you.") }
    static var howToReadMatrixStep1Bullet2Title: String { NSLocalizedString("howToReadMatrix.step1.bullet2.title", comment: "Trust the Numbers") }
    static var howToReadMatrixStep1Bullet2Text: String { NSLocalizedString("howToReadMatrix.step1.bullet2.text", comment: "Don't worry about manual calculation—what matters is the meaning behind each energy.") }
    static var howToReadMatrixStep1ProTip: String { NSLocalizedString("howToReadMatrix.step1.proTip", comment: "If you're unsure of an exact time zone, the day, month, and year are what shape the Matrix.") }

    static var howToReadMatrixStep2Title: String { NSLocalizedString("howToReadMatrix.step2.title", comment: "Find the Central Square") }
    static var howToReadMatrixStep2Intro: String { NSLocalizedString("howToReadMatrix.step2.intro", comment: "At the heart of your Matrix is a square with four corner energies and a central one. Together they describe who you are and how you move through life.") }
    static var howToReadMatrixStep2Bullet1Title: String { NSLocalizedString("howToReadMatrix.step2.bullet1.title", comment: "Character (Sky)") }
    static var howToReadMatrixStep2Bullet1Text: String { NSLocalizedString("howToReadMatrix.step2.bullet1.text", comment: "Your conscious personality and the qualities you naturally express.") }
    static var howToReadMatrixStep2Bullet2Title: String { NSLocalizedString("howToReadMatrix.step2.bullet2.title", comment: "Karma (Earth)") }
    static var howToReadMatrixStep2Bullet2Text: String { NSLocalizedString("howToReadMatrix.step2.bullet2.text", comment: "Patterns carried from the past that ask to be transformed in this lifetime.") }
    static var howToReadMatrixStep2Bullet3Title: String { NSLocalizedString("howToReadMatrix.step2.bullet3.title", comment: "Talents & Comfort Zone") }
    static var howToReadMatrixStep2Bullet3Text: String { NSLocalizedString("howToReadMatrix.step2.bullet3.text", comment: "The gifts you bring forward and the comfortable habits you tend to repeat.") }
    static var howToReadMatrixStep2Bullet4Title: String { NSLocalizedString("howToReadMatrix.step2.bullet4.title", comment: "Heart / Mission Core") }
    static var howToReadMatrixStep2Bullet4Text: String { NSLocalizedString("howToReadMatrix.step2.bullet4.text", comment: "The integrating energy at the center—your essence and the gateway to your purpose.") }

    static var howToReadMatrixStep3Title: String { NSLocalizedString("howToReadMatrix.step3.title", comment: "Read the Life Lines") }
    static var howToReadMatrixStep3Intro: String { NSLocalizedString("howToReadMatrix.step3.intro", comment: "Around the central square are lines that describe your main areas of life. Each line is built from several energies that work together.") }
    static var howToReadMatrixStep3Bullet1Title: String { NSLocalizedString("howToReadMatrix.step3.bullet1.title", comment: "Money & Finance Line") }
    static var howToReadMatrixStep3Bullet1Text: String { NSLocalizedString("howToReadMatrix.step3.bullet1.text", comment: "How you attract resources, your relationship to abundance, and where money flows freely or gets blocked.") }
    static var howToReadMatrixStep3Bullet2Title: String { NSLocalizedString("howToReadMatrix.step3.bullet2.title", comment: "Relationship Line") }
    static var howToReadMatrixStep3Bullet2Text: String { NSLocalizedString("howToReadMatrix.step3.bullet2.text", comment: "How you bond with partners, the lessons love brings, and what kind of relationships nourish you.") }
    static var howToReadMatrixStep3Bullet3Title: String { NSLocalizedString("howToReadMatrix.step3.bullet3.title", comment: "Family & Ancestral Line") }
    static var howToReadMatrixStep3Bullet3Text: String { NSLocalizedString("howToReadMatrix.step3.bullet3.text", comment: "Patterns inherited from your family system that influence your roots and sense of belonging.") }
    static var howToReadMatrixStep3ProTip: String { NSLocalizedString("howToReadMatrix.step3.proTip", comment: "Read each line as a story: light versions describe what flows naturally, shadow versions show what's ready to be healed.") }

    static var howToReadMatrixStep4Title: String { NSLocalizedString("howToReadMatrix.step4.title", comment: "Look at Your Mission") }
    static var howToReadMatrixStep4Intro: String { NSLocalizedString("howToReadMatrix.step4.intro", comment: "The mission points reveal your purpose—why your soul chose this lifetime and the contribution you're invited to make.") }
    static var howToReadMatrixStep4Bullet1Title: String { NSLocalizedString("howToReadMatrix.step4.bullet1.title", comment: "Personal Mission") }
    static var howToReadMatrixStep4Bullet1Text: String { NSLocalizedString("howToReadMatrix.step4.bullet1.text", comment: "The growth your soul came here to experience for itself.") }
    static var howToReadMatrixStep4Bullet2Title: String { NSLocalizedString("howToReadMatrix.step4.bullet2.title", comment: "Social Mission") }
    static var howToReadMatrixStep4Bullet2Text: String { NSLocalizedString("howToReadMatrix.step4.bullet2.text", comment: "How you're meant to serve and what gift you offer to the world.") }

    static var howToReadMatrixStep5Title: String { NSLocalizedString("howToReadMatrix.step5.title", comment: "Bring It All Together") }
    static var howToReadMatrixStep5Intro: String { NSLocalizedString("howToReadMatrix.step5.intro", comment: "Once you understand the parts, read the whole Matrix as a conversation between archetypes. Notice repeated energies and how the light and shadow sides relate.") }
    static var howToReadMatrixStep5Bullet1Title: String { NSLocalizedString("howToReadMatrix.step5.bullet1.title", comment: "Look for Repetitions") }
    static var howToReadMatrixStep5Bullet1Text: String { NSLocalizedString("howToReadMatrix.step5.bullet1.text", comment: "Energies that appear in multiple positions carry a strong theme in your life.") }
    static var howToReadMatrixStep5Bullet2Title: String { NSLocalizedString("howToReadMatrix.step5.bullet2.title", comment: "Hold Light & Shadow Together") }
    static var howToReadMatrixStep5Bullet2Text: String { NSLocalizedString("howToReadMatrix.step5.bullet2.text", comment: "Each energy has both gifts and challenges. Working consciously with the shadow side is where real growth happens.") }

    static var howToReadMatrixRememberTitle: String { NSLocalizedString("howToReadMatrix.remember.title", comment: "Remember") }
    static var howToReadMatrixRememberText: String { NSLocalizedString("howToReadMatrix.remember.text", comment: "Your Matrix is a map, not a verdict. It points to potentials and patterns—your free will and conscious choices write the actual story of your life.") }

    // Matrix & Mind View
    static var matrixMindTitle: String { NSLocalizedString("matrixMind.title", comment: "Matrix & Mind") }
    static var matrixMindSubtitle: String { NSLocalizedString("matrixMind.subtitle", comment: "A Tool for Self-Reflection") }

    static var matrixMindSection1Title: String { NSLocalizedString("matrixMind.section1.title", comment: "A Map of Inner Archetypes") }
    static var matrixMindSection1Text: String { NSLocalizedString("matrixMind.section1.text", comment: "The Destiny Matrix can be understood as a map of inner archetypes—universal patterns that live inside every person. Reading your chart isn't about predicting fate; it's about meeting the parts of yourself that shape how you think, feel, and choose.") }

    static var matrixMindSection2Title: String { NSLocalizedString("matrixMind.section2.title", comment: "Working with the Shadow") }
    static var matrixMindSection2Text: String { NSLocalizedString("matrixMind.section2.text", comment: "Each of the 22 energies carries both a light expression and a shadow expression. The shadow is not bad—it's the part of an archetype that runs unconsciously when ignored. Naming it gently is the first step toward integration.") }
    static var matrixMindSection2Insight: String { NSLocalizedString("matrixMind.section2.insight", comment: "What you can name, you can work with. What stays unconscious, controls you.") }

    static var matrixMindSection3Title: String { NSLocalizedString("matrixMind.section3.title", comment: "Patterns of Behavior") }
    static var matrixMindSection3Intro: String { NSLocalizedString("matrixMind.section3.intro", comment: "When you look at the lines and positions of your Matrix, you start to see how certain patterns repeat across areas of life:") }
    static var matrixMindSection3Bullet1Title: String { NSLocalizedString("matrixMind.section3.bullet1.title", comment: "Comfort Zone") }
    static var matrixMindSection3Bullet1Text: String { NSLocalizedString("matrixMind.section3.bullet1.text", comment: "Habits and identities you cling to because they feel safe—even when they no longer serve growth.") }
    static var matrixMindSection3Bullet2Title: String { NSLocalizedString("matrixMind.section3.bullet2.title", comment: "Karmic Loops") }
    static var matrixMindSection3Bullet2Text: String { NSLocalizedString("matrixMind.section3.bullet2.text", comment: "Situations that keep reappearing in slightly different costumes until the lesson is consciously met.") }
    static var matrixMindSection3Bullet3Title: String { NSLocalizedString("matrixMind.section3.bullet3.title", comment: "Ancestral Patterns") }
    static var matrixMindSection3Bullet3Text: String { NSLocalizedString("matrixMind.section3.bullet3.text", comment: "Family inheritances—beliefs, fears, and gifts—visible in the family/karmic positions of your chart.") }

    static var matrixMindSection4Title: String { NSLocalizedString("matrixMind.section4.title", comment: "Mindful Practice") }
    static var matrixMindSection4Intro: String { NSLocalizedString("matrixMind.section4.intro", comment: "The Matrix becomes most powerful when used as a mirror for daily reflection rather than as a forecast.") }
    static var matrixMindSection4Bullet1Title: String { NSLocalizedString("matrixMind.section4.bullet1.title", comment: "Journaling") }
    static var matrixMindSection4Bullet1Text: String { NSLocalizedString("matrixMind.section4.bullet1.text", comment: "Pick one energy from your chart and journal on its light and shadow as you noticed them this week.") }
    static var matrixMindSection4Bullet2Title: String { NSLocalizedString("matrixMind.section4.bullet2.title", comment: "Conscious Choice") }
    static var matrixMindSection4Bullet2Text: String { NSLocalizedString("matrixMind.section4.bullet2.text", comment: "When you recognize a pattern playing out, pause and ask: which side of this energy do I want to express right now?") }

    static var matrixMindSection5Title: String { NSLocalizedString("matrixMind.section5.title", comment: "From Insight to Choice") }
    static var matrixMindSection5Text: String { NSLocalizedString("matrixMind.section5.text", comment: "Reading your Matrix is not the end—it's the start of a conscious dialogue with yourself. The chart describes the landscape; you choose the path. Used gently, it can support therapy, coaching, and any path of self-understanding.") }

    static var matrixMindConclusion: String { NSLocalizedString("matrixMind.conclusion", comment: "The Matrix doesn't decide who you are. It invites you to remember who you came here to be.") }
    static var matrixMindInsightLabel: String { NSLocalizedString("matrixMind.insight.label", comment: "Insight") }

    // Destiny Matrix FAQ View
    static var matrixFaqTitle: String { NSLocalizedString("matrixFaq.title", comment: "Frequently Asked Questions") }
    static var matrixFaqSubtitle: String { NSLocalizedString("matrixFaq.subtitle", comment: "Common questions about the Destiny Matrix") }

    static var matrixFaqQuestion1: String { NSLocalizedString("matrixFaq.question1", comment: "What is the Destiny Matrix?") }
    static var matrixFaqAnswer1: String { NSLocalizedString("matrixFaq.answer1", comment: "The Destiny Matrix is a personal chart built from your date of birth that maps 22 universal energies onto key positions of your life: your personality, relationships, money, family, and mission. It combines numerology, Tarot archetypes, and the Eastern chakra system into one diagram.") }

    static var matrixFaqQuestion2: String { NSLocalizedString("matrixFaq.question2", comment: "Is the Matrix the same as numerology?") }
    static var matrixFaqAnswer2: String { NSLocalizedString("matrixFaq.answer2", comment: "Numerology is one of its ingredients but not the whole system. The Matrix uses numerological calculation to place 22 archetypal energies—rooted in the Major Arcana of the Tarot—onto a specific diagram, giving a more layered picture than numbers alone.") }

    static var matrixFaqQuestion3: String { NSLocalizedString("matrixFaq.question3", comment: "Why are there exactly 22 energies?") }
    static var matrixFaqAnswer3: String { NSLocalizedString("matrixFaq.answer3", comment: "The 22 energies correspond to the 22 Major Arcana of the Tarot—a complete cycle of archetypes describing the human journey from beginning (The Fool) to wholeness (The World).") }

    static var matrixFaqQuestion4: String { NSLocalizedString("matrixFaq.question4", comment: "Can my Matrix change over time?") }
    static var matrixFaqAnswer4: String { NSLocalizedString("matrixFaq.answer4", comment: "The chart itself is fixed because it's calculated from your birth date. What changes is your relationship to it—how consciously you express the light or shadow side of each energy as you grow.") }

    static var matrixFaqQuestion5: String { NSLocalizedString("matrixFaq.question5", comment: "How is it different from Tarot or astrology?") }
    static var matrixFaqAnswer5: String { NSLocalizedString("matrixFaq.answer5", comment: "Tarot is a divination tool that responds to a specific question in the moment. Astrology maps planetary positions at your birth. The Matrix is a fixed birth-chart of archetypes, focused on identity, purpose, and personal patterns rather than transits or one-off questions.") }

    static var matrixFaqQuestion6: String { NSLocalizedString("matrixFaq.question6", comment: "Can it predict the future?") }
    static var matrixFaqAnswer6: String { NSLocalizedString("matrixFaq.answer6", comment: "The Matrix doesn't predict events. It describes potentials, patterns, and lessons. Your choices, awareness, and effort decide which version of each energy actually shows up in your life.") }

    static var matrixFaqQuestion7: String { NSLocalizedString("matrixFaq.question7", comment: "Do I need a birth time or place?") }
    static var matrixFaqAnswer7: String { NSLocalizedString("matrixFaq.answer7", comment: "No. Unlike a natal astrology chart, the Destiny Matrix only needs your day, month, and year of birth.") }

    static var matrixFaqQuestion8: String { NSLocalizedString("matrixFaq.question8", comment: "Can I read someone else's Matrix?") }
    static var matrixFaqAnswer8: String { NSLocalizedString("matrixFaq.answer8", comment: "Yes—if they share their birth date with you. Many people use it to better understand their partner, family member, or child. Always read with respect and ask before sharing interpretations.") }

    static var matrixFaqQuestion9: String { NSLocalizedString("matrixFaq.question9", comment: "Is the Destiny Matrix a religion?") }
    static var matrixFaqAnswer9: String { NSLocalizedString("matrixFaq.answer9", comment: "No. The Matrix is a symbolic self-development tool. It can sit alongside any faith—or none—and works as a mirror for reflection rather than as a belief system.") }

    static var matrixFaqQuestion10: String { NSLocalizedString("matrixFaq.question10", comment: "How should I start working with my chart?") }
    static var matrixFaqAnswer10: String { NSLocalizedString("matrixFaq.answer10", comment: "Begin with the central square—your personality, karma, talents, and core energy. Read both the light and shadow sides. Then explore one life line at a time (money, relationships, family) over several weeks rather than all at once.") }

    static var matrixFaqDisclaimerTitle: String { NSLocalizedString("matrixFaq.disclaimer.title", comment: "Important Note") }
    static var matrixFaqDisclaimerText: String { NSLocalizedString("matrixFaq.disclaimer.text", comment: "The Destiny Matrix is offered as a tool for reflection and self-discovery. It is not a substitute for medical, psychological, legal, or financial advice. Trust your own judgment and seek qualified professionals when you need real-world support.") }

    // MARK: - Paywall
    static var paywallTitle: String { NSLocalizedString("paywall.title", comment: "Paywall main title") }
    static var paywallSubtitle: String { NSLocalizedString("paywall.subtitle", comment: "Paywall header subtitle") }
    static var paywallFeatureTarotTitle: String { NSLocalizedString("paywall.feature.tarot.title", comment: "Paywall feature title for unlimited tarot readings") }
    static var paywallFeatureTarotSubtitle: String { NSLocalizedString("paywall.feature.tarot.subtitle", comment: "Paywall feature subtitle for unlimited tarot readings") }
    static var paywallFeatureMatrixTitle: String { NSLocalizedString("paywall.feature.matrix.title", comment: "Paywall feature title for Destiny and Couple Matrix") }
    static var paywallFeatureMatrixSubtitle: String { NSLocalizedString("paywall.feature.matrix.subtitle", comment: "Paywall feature subtitle for Destiny and Couple Matrix") }
    static var paywallFeaturePalmTitle: String { NSLocalizedString("paywall.feature.palm.title", comment: "Paywall feature title for palm reading") }
    static var paywallFeaturePalmSubtitle: String { NSLocalizedString("paywall.feature.palm.subtitle", comment: "Paywall feature subtitle for palm reading") }
    static var paywallFeatureCompatibilityTitle: String { NSLocalizedString("paywall.feature.compatibility.title", comment: "Paywall feature title for cosmic compatibility") }
    static var paywallFeatureCompatibilitySubtitle: String { NSLocalizedString("paywall.feature.compatibility.subtitle", comment: "Paywall feature subtitle for cosmic compatibility") }
    static var paywallFeatureSaveTitle: String { NSLocalizedString("paywall.feature.save.title", comment: "Title for saving matrices feature on the paywall") }
    static var paywallFeatureSaveSubtitle: String { NSLocalizedString("paywall.feature.save.subtitle", comment: "Subtitle for saving matrices feature on the paywall") }
    static var paywallFeatureLearnTitle: String { NSLocalizedString("paywall.feature.learn.title", comment: "Title for learning about the Destiny Matrix feature on the paywall") }
    static var paywallFeatureLearnSubtitle: String { NSLocalizedString("paywall.feature.learn.subtitle", comment: "Subtitle for learning about the Destiny Matrix feature on the paywall") }
    static var paywallProductsLoading: String { NSLocalizedString("paywall.products.loading", comment: "Placeholder shown while StoreKit products are loading") }
    static var paywallProductYearly: String { NSLocalizedString("paywall.product.yearly", comment: "Label for the yearly subscription option") }
    static var paywallProductMonthly: String { NSLocalizedString("paywall.product.monthly", comment: "Label for the monthly subscription option") }
    static var paywallPeriodYearly: String { NSLocalizedString("paywall.period.yearly", comment: "Per-year suffix shown next to the yearly price") }
    static var paywallPeriodMonthly: String { NSLocalizedString("paywall.period.monthly", comment: "Per-month suffix shown next to the monthly price") }
    static var paywallBadgeBestValue: String { NSLocalizedString("paywall.badge.bestValue", comment: "Best value badge on the yearly subscription option") }
    static var paywallCtaStartTrial: String { NSLocalizedString("paywall.cta.startTrial", comment: "Paywall primary button when a free trial is available") }
    static var paywallCtaContinue: String { NSLocalizedString("paywall.cta.continue", comment: "Paywall primary button when no free trial is available") }
    static var paywallRestore: String { NSLocalizedString("paywall.restore", comment: "Restore purchases button") }
    static var paywallDisclaimer: String { NSLocalizedString("paywall.disclaimer", comment: "Footer text below the subscribe button explaining auto-renewal") }
    static var paywallErrorTitle: String { NSLocalizedString("paywall.error.title", comment: "Title shown in the paywall error alert") }
    static func paywallTrialDays(_ days: Int) -> String {
        String(format: NSLocalizedString("paywall.trial.days", comment: "Free trial description; %d is replaced with the number of days"), days)
    }

    // MARK: - Subscription
    static var subscriptionErrorVerification: String { NSLocalizedString("subscription.error.verification", comment: "Error message when a StoreKit transaction fails verification") }

}
