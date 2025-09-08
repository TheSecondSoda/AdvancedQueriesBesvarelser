CREATE OR ALTER VIEW get_orders AS
    SELECT
        [O].[OrderId],
        [O].[Email],
        [O].[PurchaseDate],
        SUM(
                [S].[Price] +
                [CT].[Price] +
                COALESCE([StandardToppings].[StandardPrice], 0) +
                COALESCE([ExtraToppings].[ExtraPrice], 0)
        ) AS 'Samlet Pris',
        SUM(
                [S].[ProductionTimeSeconds] +
                [CT].[ProductionTimeSeconds] +
                COALESCE([StandardToppings].[StandardTime], 0) +
                COALESCE([ExtraToppings].[ExtraTime], 0)
        ) AS 'Total Produktionstid'
    FROM
        [Order] [O]
    LEFT JOIN 
            [OrderPizza] [OP] ON [O].[OrderId] = [OP].[OrderId]
    LEFT JOIN 
            [Pizza] [P] ON [OP].[PizzaId] = [P].[PizzaId]
    LEFT JOIN 
            [Size] [S] ON [P].[SizeId] = [S].[SizeId]
    LEFT JOIN 
            [CrustType] [CT] ON [P].[CrustTypeId] = [CT].[CrustTypeId]
    LEFT JOIN (
            SELECT
                [PT].[PizzaId],
                SUM([T].[Price]) AS [StandardPrice],
                SUM([T].[ProductionTimeSeconds]) AS [StandardTime]
            FROM [PizzaTopping] [PT]
                     LEFT JOIN [Topping] [T] ON [PT].[ToppingId] = [T].[ToppingId]
            GROUP BY [PT].[PizzaId]
        ) [StandardToppings] ON [P].[PizzaId] = [StandardToppings].[PizzaId]
    LEFT JOIN (
            SELECT
                [OPT].[OrderPizzaId],
                SUM([T].[Price]) AS [ExtraPrice],
                SUM([T].[ProductionTimeSeconds]) AS [ExtraTime]
            FROM [OrderPizzaTopping] [OPT]
                     LEFT JOIN [Topping] [T] ON [OPT].[ToppingId] = [T].[ToppingId]
            GROUP BY [OPT].[OrderPizzaId]
        ) [ExtraToppings] ON [OP].[OrderPizzaId] = [ExtraToppings].[OrderPizzaId]
    GROUP BY
        [O].[OrderId], [O].[Email], [O].[PurchaseDate]