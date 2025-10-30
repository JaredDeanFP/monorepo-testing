import { Calculator } from 'calculator';

// Export Calculator class to global scope for JavaScriptCore
(globalThis as any).Calculator = Calculator;

// Also provide a helper function to create instances from JSON
(globalThis as any).createCalculator = function(winesJson: string, foodsJson: string, rulesJson: string) {
    try {
        const wines = JSON.parse(winesJson);
        const foods = JSON.parse(foodsJson);
        const rules = JSON.parse(rulesJson);

        // Convert subWineIds arrays back to Sets
        wines.forEach((wine: any) => {
            if (Array.isArray(wine.subWineIds)) {
                wine.subWineIds = new Set(wine.subWineIds);
            }
        });

        return new Calculator(wines, foods, rules);
    } catch (error) {
        console.error('Error creating calculator:', error);
        throw error;
    }
};
