AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Synthetic Sales Summary

## Overview

This small R project summarises revenue by product from an explicitly synthetic five-order dataset. It demonstrates a readable script, reproducible inputs, and R Markdown documentation. Customer identifiers are fictional. No market or personal data is used here.

## Files

| File | Purpose |
| --- | --- |
| sales_summary.R | Validate input and summarise product revenue |
| data/synthetic_sales.csv | Five fictional orders |
| script_documentation.Rmd | Explain and run the script |
| Reflection.md | Three reflection responses |
| README_outline.md | Concise documentation outline and comparison |

## Installation

Install R and RStudio. The script uses base R. To render the document, install `rmarkdown` and `knitr`; RStudio supplies Pandoc. From the package root run `source("setup_packages.R")` once.

## Example code

Run these commands from the standalone repository root, or from Assignment_1 in the combined package:

```r
source("sales_summary.R")
orders <- read.csv("data/synthetic_sales.csv")
result <- summarise_sales(orders)
print(result)
```

The summary has columns `Product`, `Quantity` and `Revenue`. Expected revenue is 150 for Gadget, 48 for Thingamajig and 200 for Widget, for a total of 398 synthetic currency units. These reference values are independently computed by the supplied verification script, not claimed as student calculations.

## Render documentation

```r
rmarkdown::render("script_documentation.Rmd", output_format = "html_document")
```

The R Markdown input paths are relative to its own directory. The rendered HTML displays the input table, function explanation and summary. Published repository: https://github.com/ggopgg/markdown-buddy-harpreet-singh. The R Markdown knitted successfully in the repository workflow.

## Data quality and limitations

Quantity and price must be finite numeric values, with quantity positive and price nonnegative. Missing or empty product labels are rejected. Revenue is quantity multiplied by price and rounded to two decimals after aggregation. Currency is unspecified because the dataset is fictional. This example is too small to support conclusions about real businesses.

## License

Project code and documentation use the included MIT License. The synthetic input data was generated for this assignment and contains no real customer information.

## AI Assistance Disclosure

ChatGPT helped draft the README, R script, R Markdown and reflection. The final structure was revised to state working-directory requirements, distinguish synthetic reference outputs from real execution, and document input checks. Actual user prompts are in the package appendix. The structure was compared with the installation and usage sections of the dplyr README. Markdown source checks and R Markdown execution passed. The published README was reviewed in GitHub.
