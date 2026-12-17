# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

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
