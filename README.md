AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# BDA400 assignments

Harpreet Singh, Data Science Tools and Techniques, 18 December 2026.

This package contains six assignments in separate folders. It is a local submission package. No GitHub repository or repository URL has been created, following the request to submit without GitHub.

| Folder | Main files |
| --- | --- |
| Assignment_1 | README.md, script_documentation.Rmd, sales_summary.R, Reflection.md |
| Assignment_2 | portfolio.txt, stock_utilities.R, run_preliminary.R, report |
| Assignment_3 | Singh_AI_RFunction_Assignment.R, test_function.R, reflection |
| Assignment_4 | singh_harpreet_clean_sales_data.R, raw/clean/review CSVs, summaries, reflection |
| Assignment_5 | Nine separate indicator scripts, load_indicators.R, tests, report |
| Assignment_6 | app.R, dashboard_helpers.R, cover page, user guide |

## Run from the project root

Open this folder in RStudio. Keep its folder structure intact.

```r
source("setup_packages.R")
source("Assignment_2/run_preliminary.R")
source("Assignment_3/test_function.R")
source("Assignment_4/singh_harpreet_clean_sales_data.R")
source("Assignment_5/test_indicators.R")
shiny::runApp("Assignment_6")
```

The first command installs missing packages into a local project library. Internet access is needed for package installation and Yahoo downloads. Assignment 5 indicator implementations use base R only. Assignment 6 defaults to clearly labelled synthetic demonstration data so it can be explored without a market-data connection.

## Submission notes

Read VALIDATION.md before submitting. The reports distinguish completed automated data checks from R/RStudio execution and installation screenshots that could not be obtained in this environment. Do not describe this ZIP as a published GitHub repository. Assignment 4 has its own ZIP using the specified naming convention. CSV data, portfolio.txt, LICENSE and the RStudio project file stay machine-readable; their provenance is documented in the accompanying text files.

## AI assistance disclosure

The declaration above applies throughout the package. AI drafting includes the reflection text at the user's request. It must be reviewed against the student's own experience. The supplied declaration template's claim that all calculations were personally performed has not been asserted without evidence. Appendix_AI_Prompts.md records actual user instructions and the technical design choices used in producing the files.
