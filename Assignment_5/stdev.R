# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

stdev <- function(data) {
  validate_series(data)
  data_mean <- sum(data) / length(data)
  differences <- data - data_mean
  squared_differences <- differences ^ 2
  variance <- sum(squared_differences) / length(data) # Population divisor n, not n-1.
  sqrt(variance)
}
