import Foundation
import JavaScriptCore

/// Swift wrapper for the Calculator JavaScript class
public class Calculator {
    private let context: JSContext
    private let calculatorInstance: JSValue

    /// Errors that can occur during Calculator operations
    public enum CalculatorError: Error, LocalizedError {
        case failedToLoadBundle
        case failedToEvaluateJavaScript
        case failedToCreateCalculator
        case invalidJavaScriptResult

        public var errorDescription: String? {
            switch self {
            case .failedToLoadBundle:
                return "Failed to load calculator.bundle.js from resources"
            case .failedToEvaluateJavaScript:
                return "Failed to evaluate JavaScript bundle"
            case .failedToCreateCalculator:
                return "Failed to create calculator instance"
            case .invalidJavaScriptResult:
                return "JavaScript returned an invalid result"
            }
        }
    }

    /// Initialize a new Calculator with wines, foods, and rules
    /// - Parameters:
    ///   - wines: Array of customer wines
    ///   - foods: Array of customer foods
    ///   - rules: Array of pricing rules
    /// - Throws: CalculatorError if initialization fails
    public init(
        wines: [CustomerWine],
        foods: [CustomerFood],
        rules: [FlightSoupRewardRule]
    ) throws {
        // Create JavaScript context
        guard let context = JSContext() else {
            throw CalculatorError.failedToEvaluateJavaScript
        }
        self.context = context

        // Set up error handler
        context.exceptionHandler = { context, exception in
            if let exception = exception {
                print("JavaScript Error: \(exception.toString() ?? "unknown error")")
            }
        }

        // Load the bundled JavaScript
        guard let bundleURL = Bundle.module.url(forResource: "calculator.bundle", withExtension: "js"),
              let bundleSource = try? String(contentsOf: bundleURL, encoding: .utf8) else {
            throw CalculatorError.failedToLoadBundle
        }

        // Evaluate the bundle
        context.evaluateScript(bundleSource)

        // Check for errors
        if let exception = context.exception {
            print("Failed to evaluate bundle: \(exception.toString() ?? "unknown")")
            throw CalculatorError.failedToEvaluateJavaScript
        }

        // Verify createCalculator function exists
        guard let createCalculator = context.objectForKeyedSubscript("createCalculator"),
              !createCalculator.isUndefined else {
            throw CalculatorError.failedToEvaluateJavaScript
        }

        // Convert Swift objects to JSON strings
        let encoder = JSONEncoder()

        let winesJSON = try String(data: encoder.encode(wines), encoding: .utf8) ?? "[]"
        let foodsJSON = try String(data: encoder.encode(foods), encoding: .utf8) ?? "[]"
        let rulesJSON = try String(data: encoder.encode(rules), encoding: .utf8) ?? "[]"

        // Create calculator instance
        guard let instance = createCalculator.call(withArguments: [winesJSON, foodsJSON, rulesJSON]),
              !instance.isUndefined else {
            if let exception = context.exception {
                print("Failed to create calculator: \(exception.toString() ?? "unknown")")
            }
            throw CalculatorError.failedToCreateCalculator
        }

        self.calculatorInstance = instance
    }

    /// Calculate the base cost (wines + foods)
    /// - Returns: The base cost as a Double
    /// - Throws: CalculatorError if the calculation fails
    public func calcBaseCost() throws -> Double {
        guard let result = calculatorInstance.invokeMethod("calcBaseCost", withArguments: []),
              result.isNumber else {
            throw CalculatorError.invalidJavaScriptResult
        }
        return result.toDouble()
    }

    /// Calculate the discount based on rules
    /// - Returns: The discount amount as a Double
    /// - Throws: CalculatorError if the calculation fails
    public func calcDiscount() throws -> Double {
        guard let result = calculatorInstance.invokeMethod("calcDiscount", withArguments: []),
              result.isNumber else {
            throw CalculatorError.invalidJavaScriptResult
        }
        return result.toDouble()
    }

    /// Calculate the final total (base cost - discount)
    /// - Returns: The final total as a Double
    /// - Throws: CalculatorError if the calculation fails
    public func calcNewTotal() throws -> Double {
        guard let result = calculatorInstance.invokeMethod("calcNewTotal", withArguments: []),
              result.isNumber else {
            throw CalculatorError.invalidJavaScriptResult
        }
        return result.toDouble()
    }
}
