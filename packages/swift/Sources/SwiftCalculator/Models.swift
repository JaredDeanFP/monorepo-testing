import Foundation

/// Food category enum matching TypeScript enum
public enum FoodCategory: String, Codable {
    case soup = "Soup"
    case sandwich = "Sandwich"
    case flatbread = "Flatbread"
    case appetizer = "Appetizer"
}

/// Customer wine data matching TypeScript CustomerWineDto
public struct CustomerWine: Codable, Equatable {
    public let cwId: UUID
    public let csBottleCount: Double
    public let wineId: UUID
    public let subWineIds: [UUID]
    public let price: Double

    public init(
        cwId: UUID,
        csBottleCount: Double,
        wineId: UUID,
        subWineIds: [UUID],
        price: Double
    ) {
        self.cwId = cwId
        self.csBottleCount = csBottleCount
        self.wineId = wineId
        self.subWineIds = subWineIds
        self.price = price
    }
}

/// Customer food data matching TypeScript CustomerFoodDto
public struct CustomerFood: Codable, Equatable {
    public let fId: UUID
    public let fPrice: Double
    public let fAmount: Double
    public let category: FoodCategory

    public init(
        fId: UUID,
        fPrice: Double,
        fAmount: Double,
        category: FoodCategory
    ) {
        self.fId = fId
        self.fPrice = fPrice
        self.fAmount = fAmount
        self.category = category
    }
}

/// Wine reference in a rule
public struct RuleWine: Codable, Equatable {
    public let wineId: String

    public init(wineId: String) {
        self.wineId = wineId
    }
}

/// Food reference in a rule
public struct RuleFood: Codable, Equatable {
    public let category: String

    public init(category: String) {
        self.category = category
    }
}

/// Rule data containing percentage
public struct RuleData: Codable, Equatable {
    public let percent: Double

    public init(percent: Double) {
        self.percent = percent
    }
}

/// Flight soup reward rule matching TypeScript FlightSoupRewardSchema
public struct FlightSoupRewardRule: Codable, Equatable {
    public let ruleType: String
    public let ruleName: String
    public let primaryWine: RuleWine
    public let secondaryWine: RuleWine
    public let tertiaryWine: RuleWine
    public let primaryFood: RuleFood
    public let data: RuleData

    public init(
        ruleName: String,
        primaryWine: RuleWine,
        secondaryWine: RuleWine,
        tertiaryWine: RuleWine,
        primaryFood: RuleFood,
        data: RuleData
    ) {
        self.ruleType = "FlightSoupReward"
        self.ruleName = ruleName
        self.primaryWine = primaryWine
        self.secondaryWine = secondaryWine
        self.tertiaryWine = tertiaryWine
        self.primaryFood = primaryFood
        self.data = data
    }
}
