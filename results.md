# Query results

1. How many products are active? How many are discontinued?

| Discontinued | ProductCount |
|---|---|
| 0 | 69 |
| 1 | 8 |

2. Stock and average list price by category (active products only)

| CategoryName | Products | StockUnits | AvgPrice |
|---|---|---|---|
| Seafood | 12 | 701 | 20.68 |
| Beverages | 11 | 539 | 41.02 |
| Condiments | 11 | 507 | 23.22 |
| Dairy Products | 10 | 393 | 28.73 |
| Confections | 13 | 386 | 25.16 |
| Grains/Cereals | 6 | 282 | 21.29 |
| Meat/Poultry | 2 | 136 | 15.72 |
| Produce | 4 | 74 | 29.06 |

3. Which active products are out of stock?

| ProductName | UnitsInStock | UnitsOnOrder |
|---|---|---|
| Gorgonzola Telino | 0 | 70 |

4. What should be reviewed for reorder?

| ProductName | UnitsInStock | UnitsOnOrder | ReorderLevel | ReorderStatus |
|---|---|---|---|---|
| Gorgonzola Telino | 0 | 70 | 20 | Incoming stock covers threshold |
| Sir Rodney's Scones | 3 | 40 | 5 | Incoming stock covers threshold |
| Louisiana Hot Spiced Okra | 4 | 100 | 20 | Incoming stock covers threshold |
| Longlife Tofu | 4 | 20 | 5 | Incoming stock covers threshold |
| Rogede sild | 5 | 70 | 15 | Incoming stock covers threshold |
| Scottish Longbreads | 6 | 10 | 15 | Incoming stock covers threshold |
| Mascarpone Fabioli | 9 | 40 | 25 | Incoming stock covers threshold |
| Nord-Ost Matjeshering | 10 | 0 | 15 | Check reorder |
| Maxilaku | 10 | 60 | 15 | Incoming stock covers threshold |
| Gravad lax | 11 | 50 | 25 | Incoming stock covers threshold |
| Aniseed Syrup | 13 | 70 | 25 | Incoming stock covers threshold |
| Chocolade | 15 | 70 | 25 | Incoming stock covers threshold |
| Outback Lager | 15 | 10 | 30 | Check reorder |
| Chang | 17 | 40 | 25 | Incoming stock covers threshold |
| Ipoh Coffee | 17 | 10 | 25 | Incoming stock covers threshold |
| Gnocchi di nonna Alice | 21 | 10 | 30 | Incoming stock covers threshold |
| Queso Cabrales | 22 | 30 | 30 | Incoming stock covers threshold |
| Wimmers gute Semmelknödel | 22 | 80 | 30 | Incoming stock covers threshold |

5. Average historical discount by category (one observation per order line).

| CategoryName | OrderLines | AvgDiscountPct |
|---|---|---|
| Meat/Poultry | 173 | 6.45 |
| Beverages | 404 | 6.19 |
| Seafood | 330 | 6.02 |
| Confections | 334 | 5.69 |
| Dairy Products | 366 | 5.34 |
| Condiments | 216 | 5.26 |
| Produce | 136 | 4.54 |
| Grains/Cereals | 196 | 4.53 |

6. Stock value at list price, not inventory cost.

| CategoryName | StockValueAtListPrice |
|---|---|
| Seafood | 13010.35 |
| Beverages | 12390.25 |
| Condiments | 12023.55 |
| Dairy Products | 11271.2 |
| Confections | 10392.2 |
| Grains/Cereals | 5230.5 |
| Meat/Poultry | 2916.45 |
| Produce | 2363.75 |
