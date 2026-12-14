# Car Sales dashboard (Power BI)

Analyses used-car sales records: revenue, volume, prices against the market reference price (MMR), brands, body types and states.

| Records in source | With make, model and price | Total sales | Average price | Sale dates |
|---|---|---|---|---|
| 558,837 | 548,426 | $7.51 billion | $13,689 | Jan 2014 - Jul 2015 |

Figures are calculated from the CSV after removing rows with a missing make, model or selling price.

## Report pages
- **Overview** - KPI cards, top 5 brands, monthly revenue trend, map by state, body and transmission breakdowns
- **Brand view** - revenue trend, condition by body type, detailed table
- **Model view** - colour, interior and body distributions, condition and odometer gauges

Slicers cover make, model, year, body, transmission, colour, state, seller and sale date. Buttons switch between pages.

## Files
- `dashboard.pbix` - open in Power BI Desktop
- `data/car_prices_data.zip` - source CSV, compressed (unzip before use)
- `requirements.txt` - the exam project brief

To refresh the data, point the data source to your unzipped copy of the CSV.
