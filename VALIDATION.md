AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Verification and remaining submission steps

## Completed checks

- All six uploaded instruction documents were read, including the later copy of Assignment 4, which repeats the same requirements.
- The actual sales schema and 610 data rows were inspected. An independent Python pipeline generated 407 retained records, 194 review records and nine removed exact duplicates. Row accounting, unique retained IDs, traceable source-row numbers and Decimal revenue arithmetic were checked.
- Synthetic OHLCV data were checked for positive prices, valid OHLC relationships and 260 rows per symbol. The data are explicitly fictional.
- Independent reference arithmetic for SMA, EMA, population standard deviation, outlier fences and synthetic portfolio statistics was executed in Python.
- R source was reviewed for function signatures, path handling, missing-data behaviour and date alignment. No indicator implementation imports a package.
- Markdown fence balance, relative local links, packaged file existence, DOCX ZIP structure and PDF page bounds were checked. PDF layout was reviewed from rendered pages.

## Limits that affect submission

R and RStudio were unavailable and the sandbox could not download R. None of the included R tests, R Markdown chunks or Shiny controls have been executed here. Reference results are explicitly independent computations, not invented R output. Run the supplied R scripts and preserve their real output logs before claiming they pass.

No installation or GitHub screenshots have been fabricated. Assignment 2 still requires actual screenshots of R/RStudio and package setup. GitHub deliverables in Assignments 1, 2, 5 and 6 have intentionally been omitted at the user's request, so those rubric items are unmet unless the instructor accepts a ZIP instead.

No live stock download has been verified. The Yahoo loader is supplied, and offline examples are visibly synthetic. Use the Yahoo source and save successful runtime output for the historical-data criteria.

The handouts' AI rules are internally inconsistent: they request AI-generated functions and cleaning code while also restricting AI from generating code or computing. This package gives a truthful disclosure rather than claiming unperformed student calculations. The requested Sheets-primary, independent and self/peer verification pattern has not been completed by the student. A verification worksheet and reference computations are provided to support that review.

Reflection text was drafted at the user's request. Review it against your own experience, particularly Assignment 4, which asks for the student's own words. No personal debugging or completed manual verification is asserted as a fact.

Editable DOCX files were structurally checked. The bundled document-rendering runtime was unavailable, so their exact Word pagination has not been visually verified. Matching PDFs were rendered and inspected and provide the reviewed layout.

## Suggested final review

1. Run setup_packages.R, then the Assignment 2, 3, 4 and 5 scripts from the project root.
2. Knit Assignment_1/script_documentation.Rmd from its folder.
3. Start the Shiny app, use the checks in its user guide and save genuine screenshots.
4. Open the Word reports and review names, disclosure, reflection wording and pagination.
5. Confirm with the instructor whether local ZIP delivery satisfies the repository requirements.
