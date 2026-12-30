# E-commerce Inventory Analysis

The aim is to understand which products are available, which are running low and how much stock each category holds.

**Tools:** Microsoft SQL Server, SSMS, SQL

The data is Microsoft's fictional Northwind sample (77 products, 8 categories and 2,155 order lines). The setup file contains just the three tables needed for this analysis. The original sample is [here](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs); its MIT license is included.

## Run the queries

1. Open SSMS and create a new empty database called InventoryDB.
2. Select InventoryDB, then run `setup.sql` once.
3. Open `analysis.sql` and run the six queries.

See [query results](results.md). Stock figures are a single snapshot, exclude discontinued products and do not describe historical stock levels. Discounts are historical averages by order line.

## Findings

- 69 products are active and 8 are discontinued.
- Seafood has the most active stock (701 units).
- Gorgonzola Telino is the only active product with zero stock. It has 70 units on order.

The results were checked locally using SQLite; the queries are written for SQL Server, but still need to be run in SSMS.
