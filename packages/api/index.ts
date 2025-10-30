import {Hono} from "hono";
import {Calculator} from 'calculator';
import * as crypto from "node:crypto";

const hono = new Hono();

const wine1 = crypto.randomUUID();
const wine2 = crypto.randomUUID();
const wine3 = crypto.randomUUID();
const wine4 = crypto.randomUUID();

const food1 = crypto.randomUUID();
const food2 = crypto.randomUUID();
const food3 = crypto.randomUUID();
const food4 = crypto.randomUUID();


hono.post('/test', (c) => {
    const calc = new Calculator([
        {
            wineId: wine1,
            price: 20,
            subWineIds: new Set(),
            cwId: crypto.randomUUID(),
            csBottleCount: 1
        },{
            wineId: wine2,
            price: 20,
            subWineIds: new Set(),
            cwId: crypto.randomUUID(),
            csBottleCount: 1
        },
        {
            wineId: wine3,
            price: 20,
            subWineIds: new Set(),
            cwId: crypto.randomUUID(),
            csBottleCount: 1
        },
    ], [{
        fId: food1,
        category: 'Soup',
        fPrice: 10,
        fAmount: 1
    }], [{
        primaryWine: {
            wineId: wine1
        },
        secondaryWine: {
            wineId: wine2,
        },
        tertiaryWine: {
            wineId: wine3
        },
        data: {
            percent: 10
        },
        primaryFood: {
            category: 'Soup'
        },
        ruleType: 'FlightSoupReward',
        ruleName: 'Tasty Wine Group'
    }]);

    console.log(calc.calcNewTotal())

    return c.body(null, 204)
})

export default hono;