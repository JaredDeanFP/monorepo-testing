import {z} from "zod";

const CustomerWineSchema = z.object({
    cwId: z.uuid(),
    csBottleCount: z.number(),
    wineId: z.uuid(),
    subWineIds: z.set(z.uuid()),
    price: z.number()
})
type CustomerWineDto = z.infer<typeof CustomerWineSchema>;

class CustomerWines extends Array<CustomerWineDto> {
    constructor(...items: CustomerWineDto[]) {
        super(...items.map(i => CustomerWineSchema.parse(i)));
    }

    getWinesById(wineId: string, includeSubIds: Set<string>, excludeSubIds: Set<string>): CustomerWines {
        const arr = this.filter(wine => {
            switch (true) {
                case wine.wineId != wineId:
                    return false;
                case includeSubIds.size !== 0 && !wine.subWineIds.isSubsetOf(includeSubIds):
                    return false;
                case excludeSubIds.size !== 0 && wine.subWineIds.isSubsetOf(excludeSubIds):
                    return false;
                default:
                    return true;

            }
        })
        return new CustomerWines(...arr);
    }

    getCost(): number {
        return this.reduce((previousValue, currentValue) => {
            return previousValue + currentValue.price
        }, 0)
    }
}

const CustomerFoodSchema = z.object({
    fId: z.uuid(),
    fPrice: z.number(),
    fAmount: z.number(),
    category: z.enum(['Soup', 'Sandwich', 'Flatbread', 'Appetizer'])
})
type CustomerFoodDto = z.infer<typeof CustomerFoodSchema>

class CustomerFoods extends Array<CustomerFoodDto> {
    constructor(...items: CustomerFoodDto[]) {
        super(...items.map(i => CustomerFoodSchema.parse(i)));
    }

    getFoodsById(foodId: string): CustomerFoods {
        const arr = this.filter(food => {
            switch (true) {
                case food.fId != foodId:
                    return false;
                default:
                    return true;

            }
        })
        return new CustomerFoods(...arr);
    }

    getFoodsByCategory(category: string): CustomerFoods {
        const arr = this.filter(food => {
            switch (true) {
                case food.category != category:
                    return false;
                default:
                    return true;

            }
        })
        return new CustomerFoods(...arr);
    }

    getCost(): number {
        return this.reduce((previousValue, currentValue) => {
            return previousValue + (currentValue.fPrice * currentValue.fAmount)
        }, 0)

    }
}

const BaseRuleSchema = z.object({
    ruleName: z.string(),
});

const FlightSoupRewardSchema = BaseRuleSchema.extend({
    ruleType: z.literal('FlightSoupReward'),
    primaryWine: z.object({
        wineId: z.string(),
    }),
    secondaryWine: z.object({
        wineId: z.string(),
    }),
    tertiaryWine: z.object({
        wineId: z.string(),
    }),
    primaryFood: z.object({
        category: z.string()
    }),
    data: z.object({
        percent: z.number()
    })
})

const MasterRuleSchema = z.discriminatedUnion('ruleType', [FlightSoupRewardSchema]);
type MasterRuleDto = z.infer<typeof MasterRuleSchema>;


export class Calculator {
    private wines: CustomerWines;
    private foods: CustomerFoods;
    private rules: MasterRuleDto[];

    constructor(
        customerWines: CustomerWineDto[],
        customerFoods: CustomerFoodDto[],
        rules: MasterRuleDto[]
    ) {
        this.wines = new CustomerWines(...customerWines);
        this.foods = new CustomerFoods(...customerFoods);
        this.rules = rules;
    }

    calcBaseCost() {
        return this.wines.getCost() + this.foods.getCost();
    }

    calcDiscount(): number {
        return this.rules.reduce((previousValue, rule) => {
            switch (rule.ruleType) {
                case "FlightSoupReward":
                    return previousValue + (this.foods.getFoodsByCategory(rule.primaryFood.category).getCost() +
                        this.wines.getWinesById(
                            rule.primaryWine.wineId,
                            new Set(),
                            new Set(),
                        ).getCost() + this.wines.getWinesById(
                            rule.secondaryWine.wineId,
                            new Set(),
                            new Set(),
                        ).getCost()
                        + this.wines.getWinesById(
                            rule.tertiaryWine.wineId,
                            new Set(),
                            new Set(),
                        ).getCost() * (rule.data.percent / 100))

            }
        }, 0)

    }

    calcNewTotal(): number {
        return this.calcBaseCost() - this.calcDiscount()
    }
}