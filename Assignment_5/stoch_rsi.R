# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

stoch_rsi <- function(data, period, k_period, d_period) {
  validate_series(data)
  validate_period(period); validate_period(k_period); validate_period(d_period)
  rsi_values <- rsi(data, period)
  raw_values <- rep(NA_real_, length(data))
  if (length(data) >= period) for (i in seq.int(period, length(data))) {
    window <- rsi_values[(i - period + 1L):i]
    if (anyNA(window)) next
    low <- min(window); high <- max(window)
    # No range means undefined normalisation, so preserve NA instead of dividing by zero.
    if (high > low) raw_values[i] <- (rsi_values[i] - low) / (high - low)
  }
  aligned_sma <- function(x, n) {
    if (length(x) < n) return(rep(NA_real_, length(x)))
    c(rep(NA_real_, n - 1L), sma(x, n))
  }
  k_line <- aligned_sma(raw_values, k_period)
  d_line <- aligned_sma(k_line, d_period)
  list(k_line = k_line, d_line = d_line)
}
