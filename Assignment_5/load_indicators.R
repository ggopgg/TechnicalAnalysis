# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# When called from the root, load each implementation in dependency order.
indicator_dir <- if (file.exists("Assignment_5/sma.R")) "Assignment_5" else if (file.exists("sma.R")) "." else "../Assignment_5"
for (indicator_file in c("validation_helpers", "sma", "ema", "macd", "stdev", "linreg", "rsi", "stoch_rsi", "crossover", "crossunder")) {
  source(file.path(indicator_dir, paste0(indicator_file, ".R")), local = TRUE)
}
