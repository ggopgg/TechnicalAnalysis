# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

sma <- function(data, period) {
  validate_series(data, allow_na = TRUE)
  validate_period(period)
  if (length(data) < period) stop("Data length should be greater than or equal to the period.")
  sma_values <- rep(NA_real_, length(data) - period + 1L)
  for (i in seq_along(sma_values)) {
    window <- data[i:(i + period - 1L)]
    if (!anyNA(window)) sma_values[i] <- sum(window) / period
  }
  sma_values
}
