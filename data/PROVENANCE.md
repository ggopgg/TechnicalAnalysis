AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Data provenance

synthetic_ohlcv.csv was generated deterministically for this package, not downloaded from a financial provider. Each of three real ticker labels identifies a fictional series of 260 weekday observations beginning 1 January 2025. Weekdays include possible exchange holidays because no trading calendar is implied. Close = 100 + 30*j + 0.12*i + 7*sin(i/10+j) + 2*sin(i/3), where j is 0, 1 or 2 and i starts at 0. Open uses the prior close plus 0.5*sin(i); high and low bound the open and close. Volume is also synthetic. Adjusted equals Close because no corporate actions are simulated. The DataSource column must accompany any presentation of these data.

Assignment 2 supplies a quantmod/Yahoo loader for genuine data. Assignment 6 has an explicit Yahoo source option and never silently substitutes synthetic data if a download fails. No live-data retrieval is claimed in the submitted evidence.
