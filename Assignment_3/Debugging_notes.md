AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Function revision and test plan

The initial draft uses `quantile()` without a missing-value policy. With an NA present, the calculation stops. The final version explicitly removes missing observations when `na.rm = TRUE` and returns their original indices. It rejects invalid types, matrices, invalid multipliers and infinities. A consistent list is returned even for empty and all-missing inputs.

The zero-IQR rule remains literal: observations outside the quartile fences are removed even if most observations are identical. A single value is retained. This is a documented statistical choice, not a guarantee that any rejected observation is incorrect.

Reference example: `c(10, 15, 999, 20, 25)` has sorted values 10, 15, 20, 25, 999. Type-7 Q1 is 15 and Q3 is 25, giving IQR 10 and fences 0 and 40. The outlier is 999. These are independently computed reference expectations. Run `source("Assignment_3/test_function.R")` from the package root to produce actual R console evidence.

## Short reflection

A short prompt can produce the central IQR calculation but leaves important behaviour unspecified. Missing values, invalid arguments and empty inputs need explicit decisions before the function is dependable. Returning original indices makes it easier to explain which observations were removed. A comparison with another function also needs care because R's boxplot hinges and type-7 quantiles are not identical definitions. AI suggestions are therefore useful starting points, while execution and interpretation still need review.
