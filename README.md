# Retail Sales & Profitability Analytics

A reproducible Indian retail analytics portfolio project focused on revenue growth, product profitability, regional performance and discount risk. Built with **MySQL 8**, **Power BI** and **DAX**. Written as a campus-placement case study for Data Analyst / Business Analyst roles.

> This is a fictional dataset, not an actual retailer's performance. Power BI project source is authored offline; Power BI Desktop runtime validation is still required.

## Executive summary: 2024–2025

| KPI | Result |
|---|---:|
| Orders | 1,028 |
| Order lines | 1,599 |
| Revenue | INR 6,139,340 |
| Gross profit | INR 909,514 |
| Gross margin | 14.8% |
| 2025 revenue growth | 20.7% |

### Business question

Which products, regions and discount bands drive profitable growth? The 25–30% discount band has a negative weighted margin (-5.8%) and 230 loss-making order lines. A disciplined promotion experiment, not a blanket causal claim, is the proposed next step.

## Dashboard design and data model

Five interactive report pages: Executive Overview, Sales Performance, Product Profitability, Regional Performance, Discount Impact. Each has year, region, category and channel slicers.

The Power BI project is supplied as editable PBIP / PBIR / TMDL source, including 11 DAX measures, 50 visuals, and a three-table star model:

- Sales: one row per order line; filterable region, channel and discount band.
- Product: 12 items, three categories, one-to-many to Sales.
- Calendar: all 731 daily dates from 2024–2025, one-to-many to Sales.

![Executive overview – data-derived design preview, not a Power BI screenshot](dashboard_preview.png)

## Download the full project

[Retail_Sales_PowerBI_Project.zip](Retail_Sales_PowerBI_Project.zip) includes the native Power BI PBIP project with all report and semantic-model folders, SQL, datasets, documentation and scripts. The adjacent CSV, SQL and DAX files are also available for quick browsing. Extract the ZIP before running the project instructions.

## Reproduce

1. Download or clone the repository. If files are packaged in a ZIP, extract it first.
2. In Windows Power BI Desktop, open `powerbi/RetailSales.pbip` (keep both report/model directories together). Enable project/PBIR preview features only if your version requires them. Select **Refresh** to populate the import model. Source CSVs are embedded in its Power Query partitions; no external connection is required. Check totals against the table above, test slicers, then save as PBIX if desired. On macOS this step needs Windows or a compatible remote environment.
3. From the extracted project root, run `mysql --local-infile=1 -u YOUR_USER -p < sql/retail_analysis.sql` using a development MySQL instance. The script creates a dedicated sample schema and imports CSVs. A local-infile setting may require enabling it for the sample instance; do not enable it on production simply for this project.
4. Optional: `python scripts/generate_data.py` then `python powerbi/build_project.py` to regenerate dataset and model.
5. `python scripts/validate_and_analyze.py` reproduces the findings and checks dataset integrity, query outputs, report JSON bindings and layout.

## Repository structure

- `data/` — three CSVs (synthetic, seeded and reproducible; no personal data)
- `sql/` — schema, data import and seven analytical query sections
- `powerbi/` — editable Power BI project and DAX formulas
- `docs/` — findings, requirements/data dictionary, interview preparation and a data-derived dashboard design preview
- `scripts/` — deterministic data generation and local validation

## Validation and limitations

CSV relationships, line-level arithmetic, exact embedded-data parity, local analysis queries (SQLite-compatible SELECTs), JSON parsing, field references and non-overlapping report layout passed. MySQL server import, Power BI Desktop rendering, refresh and DAX runtime have not been tested here; the PBIP is an offline-authored project, not a published report or PBIX. Gross profit excludes overhead, shipping, returns and taxes. Results are simulated and must not be represented as employer outcomes.

## Next steps

Validate in Windows Power BI Desktop, capture actual report screenshots, and disclose the simulated source when discussing findings in interviews.
