# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

validate_series <- function(data, allow_na = FALSE) {
  if (!is.numeric(data) || !is.null(dim(data)) || !length(data)) stop("Supply a nonempty numeric vector.")
  if (any(is.infinite(data)) || (!allow_na && anyNA(data))) stop("Non-finite data are not supported here.")
  invisible(TRUE)
}
validate_period <- function(period, minimum = 1L) {
  if (!is.numeric(period) || length(period) != 1L || !is.finite(period) ||
      period < minimum || period != floor(period)) stop("Invalid integer period.")
  invisible(TRUE)
}
