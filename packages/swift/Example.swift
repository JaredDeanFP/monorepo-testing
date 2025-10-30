// Example usage of SwiftCalculator
// This file demonstrates how to use the calculator in a Swift application

import SwiftCalculator
import Foundation

func exampleUsage() {
    do {
        // Create some wine IDs
        let wine1 = UUID()
        let wine2 = UUID()
        let wine3 = UUID()

        // Create a wine order
        let wines = [
            CustomerWine(
                cwId: UUID(),
                csBottleCount: 1,
                wineId: wine1,
                subWineIds: [],
                price: 25.00
            ),
            CustomerWine(
                cwId: UUID(),
                csBottleCount: 2,
                wineId: wine2,
                subWineIds: [],
                price: 30.00
            ),
            CustomerWine(
                cwId: UUID(),
                csBottleCount: 1,
                wineId: wine3,
                subWineIds: [],
                price: 35.00
            )
        ]

        // Create a food order
        let foods = [
            CustomerFood(
                fId: UUID(),
                fPrice: 12.00,
                fAmount: 2,
                category: .soup
            ),
            CustomerFood(
                fId: UUID(),
                fPrice: 15.00,
                fAmount: 1,
                category: .sandwich
            )
        ]

        // Create pricing rules (empty for this example)
        let rules: [FlightSoupRewardRule] = []

        // Initialize the calculator
        let calculator = try Calculator(wines: wines, foods: foods, rules: rules)

        // Calculate costs
        let baseCost = try calculator.calcBaseCost()
        let discount = try calculator.calcDiscount()
        let finalTotal = try calculator.calcNewTotal()

        // Print results
        print("====== Order Summary ======")
        print("Wines:")
        wines.forEach { wine in
            print("  - \(wine.csBottleCount)x bottle(s) @ $\(wine.price) = $\(wine.csBottleCount * wine.price)")
        }
        print("Foods:")
        foods.forEach { food in
            print("  - \(food.fAmount)x \(food.category.rawValue) @ $\(food.fPrice) = $\(food.fAmount * food.fPrice)")
        }
        print("===========================")
        print("Base Cost:  $\(String(format: "%.2f", baseCost))")
        print("Discount:   $\(String(format: "%.2f", discount))")
        print("Final Total: $\(String(format: "%.2f", finalTotal))")
        print("===========================")

    } catch {
        print("Error: \(error)")
    }
}

// Run the example
// Note: Uncomment the line below to run this example
// exampleUsage()
