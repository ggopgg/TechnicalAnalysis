# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

rsi <- function(data, period) {
  validate_series(data)
  validate_period(period)
  rsi_values <- rep(NA_real_, length(data))
  if (length(data) <= period) return(rsi_values)
  changes <- diff(data)
  gains <- pmax(changes, 0)
  losses <- pmax(-changes, 0)
  avg_gain <- sum(gains[seq_len(period)]) / period
  avg_loss <- sum(losses[seq_len(period)]) / period
  score <- function(gain, loss) {
    if (gain == 0 && loss == 0) return(50) # Neutral convention for a flat series.
    if (loss == 0) return(100)
    if (gain == 0) return(0)
    100 - 100 / (1 + gain / loss)
  }
  rsi_values[period + 1L] <- score(avg_gain, avg_loss) # Seed once; do not smooth this change twice.
  if (length(data) > period + 1L) for (i in (period + 2L):length(data)) {
    avg_gain <- (avg_gain * (period - 1) + gains[i - 1L]) / period
    avg_loss <- (avg_loss * (period - 1) + losses[i - 1L]) / period
    rsi_values[i] <- score(avg_gain, avg_loss)
  }
  rsi_values
}
