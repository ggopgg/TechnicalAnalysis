# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# When called from the root, load each implementation in dependency order.
indicator_dir <- if (file.exists("Assignment_5/sma.R")) "Assignment_5" else if (file.exists("sma.R")) "." else "../Assignment_5"
for (indicator_file in c("validation_helpers", "sma", "ema", "macd", "stdev", "linreg", "rsi", "stoch_rsi", "crossover", "crossunder")) {
  source(file.path(indicator_dir, paste0(indicator_file, ".R")), local = TRUE)
}
