AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Portfolio dashboard guide

1. Open the package root in RStudio and run `source("setup_packages.R")`.
2. Run `shiny::runApp("Assignment_6")`.
3. Begin with Synthetic demonstration, AAPL and the supplied 2025 range. The source label remains visible above the chart.
4. Select Daily, Weekly or Monthly bars and choose a line, area or candlestick chart.
5. Toggle Moving averages, RSI and MACD independently. RSI and MACD use separate panels with appropriate units.
6. Change the MA periods to compare crossover events. A Buy is produced only when the short MA moves from at or below the long MA to above it. A Sell is the reverse. Other bars show Hold.
7. Choose Yahoo Finance and click Load data to obtain genuine history. Connection and source failures appear as messages. No synthetic replacement is silently supplied.
8. Use Download displayed data to inspect the exact plotted bars and indicators.

Price calculations consistently use unadjusted Close. No trade execution, backtest or profit estimate is implemented. Signals are descriptive educational annotations. Historical dates and indicator periods must be reviewed before interpreting them.

The app code has been statically reviewed but not launched in R in this environment. A reviewer should check all three chart types, all three time frames, indicator toggles, a crossed MA-period input, an empty date range, a Yahoo connection failure and the downloaded CSV before claiming runtime verification.
