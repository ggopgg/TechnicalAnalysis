AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Execution and validation record

## R execution

The submitted scripts were executed under R in GitHub Actions on Ubuntu 24.04. Actual version details are in ci_outputs/session_info.txt and ci_outputs/package_versions.csv.

Passed checks:

- Every R source file parsed.
- The outlier function passed normal, missing, empty, constant and invalid-input cases.
- All nine indicator groups passed numerical and edge-case assertions.
- Cleaning produced 407 retained rows, 194 review rows and nine exact duplicate copies; output matched an independent implementation.
- Synthetic stock statistics agreed with independent Python reference values.
- The R Markdown knitted successfully and its assertions passed.
- Historical Yahoo data were downloaded, then statistics and price/SMA plots were generated from the saved snapshot.
- Weekly/monthly OHLCV aggregation preserved total volume, and indicator vectors remained aligned.

## Application checks

The browser result file records the actual executed checks. Screenshots show the historical daily chart, area/candlestick chart types, weekly/monthly bars, invalid-period validation and a real RStudio Server session. No screenshots of a Windows installer were fabricated. The environment was provisioned by the checked-in workflow rather than by a manual Windows installation.

## Repositories and repeatability

https://github.com/ggopgg/TechnicalAnalysis

https://github.com/ggopgg/markdown-buddy-harpreet-singh

The workflows preserve outputs as downloadable artifacts. The ZIP also contains the relevant evidence, so its use does not depend on artifact retention. Finance snapshots retain their provider and retrieval provenance. Synthetic fixture data are explicitly separated from market data.

## Academic review

AI assistance is disclosed. Reflections were drafted at the user's request and should be reviewed against the submitter's experience. The handouts' requested personal Sheets/self-check attestations are not asserted as facts. Verification_worksheet.csv supplies a place for that independent personal review. Unknown products and quarantined transactions remain visible rather than being represented as recovered facts.
