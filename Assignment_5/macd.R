# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

macd <- function(data, short_period, long_period, signal_period) {
  validate_series(data)
  validate_period(short_period); validate_period(long_period); validate_period(signal_period)
  if (short_period >= long_period) stop("short_period must be less than long_period.")
  short_ema <- ema(data, short_period)
  long_ema <- ema(data, long_period)
  macd_line <- short_ema - long_ema
  signal_line <- ema(macd_line, signal_period)
  list(macd_line = macd_line, signal_line = signal_line, histogram = macd_line - signal_line)
}
