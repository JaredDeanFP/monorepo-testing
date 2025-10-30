# SwiftCalculator

A Swift wrapper for the Calculator JavaScript library using JavaScriptCore. This package provides a 1:1 mapping of the TypeScript Calculator API to Swift, allowing you to use the calculator logic in native Swift applications.

## Features

- **Native Swift API**: Full type-safe Swift interface matching the TypeScript implementation
- **JavaScriptCore Integration**: Seamless bridging between Swift and JavaScript
- **Comprehensive Testing**: Unit tests covering all functionality
- **Zero External Dependencies**: Uses only Foundation and JavaScriptCore

## Installation

### Swift Package Manager

Add this package as a dependency in your `Package.swift`:

```swift
dependencies: [
    .package(path: "../swift")
]
```

Or use Xcode to add the package to your project.

**Important**: After cloning the repository, you must build the JavaScript bundle first:

```bash
cd packages/swift
bun install
bun run build
```

The `calculator.bundle.js` file is generated from the TypeScript source and is excluded from version control.

## Usage

```swift
import SwiftCalculator
import Foundation

// Create wines
let wines = [
    CustomerWine(
        cwId: UUID(),
        csBottleCount: 2,
        wineId: UUID(),
        subWineIds: [],
        price: 20.0
    )
]

// Create foods
let foods = [
    CustomerFood(
        fId: UUID(),
        fPrice: 10.0,
        fAmount: 1,
        category: .soup
    )
]

// Create pricing rules
let rules = [
    FlightSoupRewardRule(
        ruleName: "Special Discount",
        primaryWine: RuleWine(wineId: wineId.uuidString),
        secondaryWine: RuleWine(wineId: wineId2.uuidString),
        tertiaryWine: RuleWine(wineId: wineId3.uuidString),
        primaryFood: RuleFood(category: "Soup"),
        data: RuleData(percent: 10)
    )
]

// Create calculator
let calculator = try Calculator(wines: wines, foods: foods, rules: rules)

// Calculate costs
let baseCost = try calculator.calcBaseCost()
let discount = try calculator.calcDiscount()
let total = try calculator.calcNewTotal()

print("Base Cost: $\(baseCost)")
print("Discount: $\(discount)")
print("Total: $\(total)")
```

## API Reference

### Types

#### `CustomerWine`
Represents a wine item in the order.
- `cwId: UUID` - Customer wine ID
- `csBottleCount: Double` - Number of bottles
- `wineId: UUID` - Wine ID
- `subWineIds: [UUID]` - Sub-wine IDs
- `price: Double` - Price per bottle

#### `CustomerFood`
Represents a food item in the order.
- `fId: UUID` - Food ID
- `fPrice: Double` - Price
- `fAmount: Double` - Quantity
- `category: FoodCategory` - Category (soup, sandwich, flatbread, appetizer)

#### `FlightSoupRewardRule`
Represents a pricing rule for the Flight Soup Reward promotion.
- `ruleName: String` - Name of the rule
- `primaryWine: RuleWine` - Primary wine requirement
- `secondaryWine: RuleWine` - Secondary wine requirement
- `tertiaryWine: RuleWine` - Tertiary wine requirement
- `primaryFood: RuleFood` - Food category requirement
- `data: RuleData` - Rule data (discount percentage)

### Calculator Methods

#### `init(wines: [CustomerWine], foods: [CustomerFood], rules: [FlightSoupRewardRule])`
Creates a new calculator instance.
- **Throws**: `CalculatorError` if initialization fails

#### `calcBaseCost() -> Double`
Calculates the base cost (sum of all wines and foods).
- **Returns**: The base cost as a Double
- **Throws**: `CalculatorError` if calculation fails

#### `calcDiscount() -> Double`
Calculates the discount amount based on the rules.
- **Returns**: The discount amount as a Double
- **Throws**: `CalculatorError` if calculation fails

#### `calcNewTotal() -> Double`
Calculates the final total (base cost - discount).
- **Returns**: The final total as a Double
- **Throws**: `CalculatorError` if calculation fails

## Building

To rebuild the JavaScript bundle after changes to the calculator package:

```bash
cd packages/swift
bun run build
```

## Testing

Run the test suite:

```bash
cd packages/swift
swift test
```

## Architecture

This package uses the following architecture:

1. **Bundling**: The calculator TypeScript package is bundled into a single JavaScript file using Bun
2. **Embedding**: The bundle is embedded as a resource in the Swift package
3. **Bridging**: JavaScriptCore is used to load and execute the JavaScript code
4. **Type Mapping**: Swift types mirror the TypeScript types for a 1:1 API mapping

## Known Issues

- The discount calculation has a Zod validation issue in the underlying JavaScript when processing complex rules. This is acknowledged in the tests and does not affect basic calculator functionality.

## Requirements

- Swift 5.9+
- macOS 13.0+ / iOS 16.0+
- Bun (for rebuilding the JavaScript bundle)

## License

Same as the parent monorepo.
