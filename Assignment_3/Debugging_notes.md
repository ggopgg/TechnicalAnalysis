AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Function revision and test plan

The initial draft uses `quantile()` without a missing-value policy. With an NA present, the calculation stops. The final version explicitly removes missing observations when `na.rm = TRUE` and returns their original indices. It rejects invalid types, matrices, invalid multipliers and infinities. A consistent list is returned even for empty and all-missing inputs.

The zero-IQR rule remains literal: observations outside the quartile fences are removed even if most observations are identical. A single value is retained. This is a documented statistical choice, not a guarantee that any rejected observation is incorrect.

Reference example: `c(10, 15, 999, 20, 25)` has sorted values 10, 15, 20, 25, 999. Type-7 Q1 is 15 and Q3 is 25, giving IQR 10 and fences 0 and 40. The outlier is 999. These are independently computed reference expectations. Run `source("Assignment_3/test_function.R")` from the package root to reproduce the passing R console evidence included in runtime_outputs.

## Short reflection

A short prompt can produce the central IQR calculation but leaves important behaviour unspecified. Missing values, invalid arguments and empty inputs need explicit decisions before the function is dependable. Returning original indices makes it easier to explain which observations were removed. A comparison with another function also needs care because R's boxplot hinges and type-7 quantiles are not identical definitions. AI suggestions are therefore useful starting points, while execution and interpretation still need review.
