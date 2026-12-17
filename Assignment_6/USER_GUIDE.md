AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Portfolio dashboard guide

1. Open the package root in RStudio and run `source("setup_packages.R")`.
2. Run `shiny::runApp("Assignment_6")`.
3. Begin with Saved historical data, AAPL and the supplied 2025 range. The source label remains visible above the chart.
4. Select Daily, Weekly or Monthly bars and choose a line, area or candlestick chart.
5. Toggle Moving averages, RSI and MACD independently. RSI and MACD use separate panels with appropriate units.
6. Change the MA periods to compare crossover events. A Buy is produced only when the short MA moves from at or below the long MA to above it. A Sell is the reverse. Other bars show Hold.
7. Choose Yahoo Finance and click Load data to obtain genuine history. Connection and source failures appear as messages. No synthetic replacement is silently supplied.
8. Use Download displayed data to inspect the exact plotted bars and indicators.

Price calculations consistently use unadjusted Close. No trade execution, backtest or profit estimate is implemented. Signals are descriptive educational annotations. Historical dates and indicator periods must be reviewed before interpreting them.

The app was launched in R and exercised in Chromium. The recorded checks cover daily/weekly/monthly bars, line/area/candlestick charts, indicator toggles, invalid MA ordering and CSV export. ci_outputs/browser_results.json and the captured screenshots preserve the evidence. Data-source outages and market interpretation remain external limitations.
