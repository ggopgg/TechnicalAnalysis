# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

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
