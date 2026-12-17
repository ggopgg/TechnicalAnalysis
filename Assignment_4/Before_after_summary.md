AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Before and after data checks

These outputs were produced by an independent Python implementation of the documented R pipeline. They are not RStudio console logs. The R script was also executed successfully; runtime_outputs contains its actual before/after log and CSVs, which agree with this independent check.

| Measure | Result |
| --- | --- |
| Raw rows | 610 |
| Exact duplicate rows removed | 9 |
| Rows after exact deduplication | 601 |
| Conflicting OrderID 265 rows quarantined | 2 |
| Missing quantity rows quarantined after prior steps | 94 |
| Nonpositive quantity rows quarantined after prior steps | 79 |
| Extreme quantity rows quarantined after prior steps | 19 |
| Total quarantined rows | 194 |
| Clean rows | 407 |
| Clean Unknown product rows | 29 |
| Retained-order revenue (unspecified currency) | 1106809.13 |

Raw missing values: Product 49, Quantity 95, OrderID 0, Price 0, Customer 0. Raw nonpositive quantities: 44 zero and 37 negative, including duplicated observations. Raw quantity-1000 rows: 20. Raw price-300 rows: 10. Before cleaning, all present product labels already belong to Gadget, Thingamajig and Widget, and all customer names are lowercase. Formatting is standardised defensively; no inconsistent regions or missing customer IDs were invented.

The row reconciliation is 610 = 9 exact duplicate rows + 194 quarantined rows + 407 retained rows. Within the 194 quarantined rows, conflict classification takes priority, then missing quantity, nonpositive quantity, and extreme quantity. Therefore raw defect counts overlap and must not be added to obtain the retained total.

OrderID 265 appears with Quantity 1000 and Quantity 25 and otherwise matching details. Both records are quarantined. Missing products are kept as the explicit category Unknown; they are not inferred. Quantities above 500 are quarantined under a provisional review rule. Quantities of 100 are preserved as possible bulk orders and flagged. Prices of 300 are preserved and flagged because price alone is insufficient evidence of an error. The 407 retained rows contain 29 Unknown products and no missing mandatory field values, but those category labels still represent unresolved information.

Revenue is a descriptive sum over the retained subset only. Excluding records changes coverage, so it must not be reported as complete company revenue. No currency is supplied by the input file.
