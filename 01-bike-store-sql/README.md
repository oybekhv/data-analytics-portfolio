# Bike Store database (SQL Server)

Turns the CSV files of a three-store bicycle retailer into a relational database with reporting views and stored procedures.

## Contents
- `sql/` - scripts, numbered in run order
- `data/` - source CSV files and a relationship diagram
- `presentation.pptx` - project presentation (in Uzbek)

## How to run
1. Create a database (the commands are commented out at the top of `01_create_tables.sql`).
2. Copy `data/` to `C:\bike-store\data\`, or edit the paths in `02_load_data.sql`.
3. Run the scripts in order, 01 to 04.

`staffs_fixed.csv` and `orders_fixed.csv` are the corrected files used for loading.

## Reporting objects
**Views:** `vw_StoreSalesSummary`, `vw_TopSellingProducts`, `vw_InventoryStatus`, `vw_StaffPerformance`, `vw_RegionalTrends`, `vw_SalesByCategory`

**Stored procedures:** `sp_CalculateStoreKPI`, `sp_GenerateRestockList`, `sp_CompareSalesYearOverYear`, `sp_GetCustomerProfile`

## Data problems solved while loading
- Column order in `staffs.csv` did not match the table.
- Text `NULL` values in staff and order files broke type conversion.
- Foreign keys prevented truncating or dropping partly loaded tables.
- `stores.csv` was missing from the initial files.
