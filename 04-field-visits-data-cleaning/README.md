# Field visit data cleaning (Python)

Validates visit records of sales agents for a fictional distributor. The data is **synthetic**: 1,200 visits by 20 agents, with defects injected on purpose.

## Files
- `making_data.ipynb` - generates the data, loads it into SQLite, runs first checks
- `cleaning_data.ipynb` - cleaning and rejection rules
- `data/raw_visits.csv` - raw records
- `data/_truth.csv` - true defect label of each row, for checking the rules
- `data_quality_issues.xlsx` - catalogue of the defects (in Uzbek)

## Rules implemented
| Rule | Action |
|---|---|
| R01 | Normalise case and spaces in store names and units |
| R02 | Convert boxes and cartons to pieces |
| R03 | Reject visits outside 08:00-19:00 |
| R04 | Reject dates after the reporting period |
| R05 | Reject empty, negative or implausibly large quantities |

## Next steps
- R06: reject duplicate visits
- Handle the "MChJ" suffix and apostrophes in store names
- Flag amount mismatches, missing GPS and repeated GPS points
- Measure rule accuracy against `_truth.csv`

## How to run
Requires Python with `pandas` and Jupyter. Run the notebooks from this folder.
