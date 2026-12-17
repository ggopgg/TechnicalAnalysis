# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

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
