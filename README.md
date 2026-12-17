AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# BDA400 final submission

Harpreet Singh, Data Science Tools and Techniques, 18 December 2026.

## Repositories

- Assignments 2–6 and complete source: https://github.com/ggopgg/TechnicalAnalysis
- Assignment 1 documentation project: https://github.com/ggopgg/markdown-buddy-harpreet-singh

## Contents

| Assignment | Submitted materials |
| --- | --- |
| 1 | README, R Markdown, script, synthetic input, rendered HTML and reflection |
| 2 | Word/PDF report, portfolio symbols, live-data loader, historical CSVs, statistics, chart and execution log |
| 3 | Initial/final outlier functions, annotated code, passing R tests and reflection |
| 4 | Cleaning script, raw/clean/review data, actual before/after R output and reflection |
| 5 | Nine separate base-R indicators, passing tests, explanation report |
| 6 | Shiny dashboard, interaction checks, screenshots and cover report |

## Reproduce

Open BDA400.Rproj in RStudio. From this folder:

```r
source("setup_packages.R")
options(bda400.source = "snapshot")
source("Assignment_2/run_preliminary.R")
source("Assignment_3/test_function.R")
source("Assignment_4/singh_harpreet_clean_sales_data.R")
source("Assignment_5/test_indicators.R")
rmarkdown::render("Assignment_1/script_documentation.Rmd")
shiny::runApp("Assignment_6")
```

The supplied historical snapshot allows reproduction without another finance download. Choose Yahoo Finance or Stooq explicitly to refresh prices. The synthetic fixture is separate and visibly labelled.

## Verification

The R checks and R Markdown assertions passed in GitHub Actions. Chromium checks exercised chart types, OHLCV time frames, indicator toggles, an invalid-period message and CSV export. ci_outputs contains real logs, package versions, screenshots and the browser result record. The RStudio screenshot comes from a real isolated Linux RStudio Server session. See VALIDATION.md for source and environment details.
