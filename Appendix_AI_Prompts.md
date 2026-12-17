AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# AI prompts and response record

Tool: ChatGPT, GPT-6 (Codex). Date: 18 December 2026, Asia/Karachi.

## Actual user instructions

| Instruction | Resulting response |
| --- | --- |
| make this assignment | Read the uploaded BDA400 instructions and dataset; plan separate assignment folders. |
| this one too | Compare the additional Assignment 4 PDF with the existing copy and include its requirements. |
| all of them | Prepare all six BDA400 assignments using Harpreet Singh, as confirmed by the preceding question. |
| just write by yourself | Draft the reflection rather than wait for the student's personal text. |
| no need to put label it as AI-assisted | Present the reflection as normal prose while preserving the overall assignment disclosure. |

The initial local-only preference was superseded by explicit permission to create both public repositories and run GitHub Actions. Both repositories were created through the signed-in browser.

## Technical refinements made in this session

These are a design record, not fabricated screenshots or a claimed multi-turn conversation with a second AI service.

- Documentation: use an overview, installation instructions, working-directory-specific examples, limitations, license and disclosure. State which checks have actually occurred.
- Custom function: begin with the simple IQR rule, then define missing-value policy, input checks, empty-output behaviour and original row indices. Explain the distinction between boxplot hinges and type-7 quartiles.
- Sales cleaning: inspect the real columns before using example code. Remove exact duplicates first, quarantine contradictory IDs, do not invent quantities, retain unknown products with a visible label, and separate provisional outlier review from proven errors.
- Indicators: follow compact SMA and first-value EMA conventions; use population SD; fix the regression-window off-by-one, RSI seed double counting and StochRSI future-data leakage; document deviations from ambiguous pseudocode.
- Dashboard: calculate indicators before display filtering, aggregate true OHLCV bars, show RSI/MACD on separate axes and label the synthetic source explicitly.

## Key response summary

The file contains 610 rows, nine exact duplicates and a conflicting ID 265. An auditable conservative pipeline retains 407 rows and quarantines 194. Independent calculations were executed in Python and cross-checked by real R execution. GitHub repositories, rendered R Markdown, live historical data and application screenshots are included. Personal verification is not asserted on the student’s behalf.

## Sources checked

- Uploaded BDA400 Assignments 1 to 6 instruction PDFs and supplied sales CSV.
- https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax
- https://github.com/tidyverse/dplyr
- https://www.quantmod.com/documentation/getSymbols.html
- https://rdrr.io/cran/TTR/man/RSI.html (package manual)
- https://shiny.posit.co/r/getstarted/

## Follow-up user instructions

The user requested completion of the missing runtime verification, approved both public repositories and GitHub Actions, and completed GitHub sign-in. The verification workflow was then executed and its actual outputs were preserved.
