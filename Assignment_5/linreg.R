# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

linreg <- function(regressionSource, regressionLength, regressionOffset) {
  validate_series(regressionSource)
  validate_period(regressionLength, minimum = 2L)
  validate_period(regressionOffset, minimum = 0L)
  n <- length(regressionSource)
  if (regressionLength > n) stop("regressionLength exceeds the data length.")
  if (regressionOffset >= regressionLength) stop("regressionOffset must be less than regressionLength.")
  end_index <- n - regressionOffset
  start_index <- end_index - regressionLength + 1L
  if (start_index < 1L) stop("Not enough history for the requested length and offset.")
  source_subset <- regressionSource[start_index:end_index]
  index_values <- seq_along(source_subset)
  mean_index <- sum(index_values) / length(index_values)
  mean_source <- sum(source_subset) / length(source_subset)
  numerator <- sum((index_values - mean_index) * (source_subset - mean_source))
  denominator <- sum((index_values - mean_index) ^ 2)
  slope <- numerator / denominator
  intercept <- mean_source - slope * mean_index
  list(slope = slope, intercept = intercept,
       predicted_values = slope * index_values + intercept)
}
