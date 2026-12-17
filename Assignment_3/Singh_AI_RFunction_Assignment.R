# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Task: remove numeric outliers using Tukey's 1.5-IQR rule while preserving input order.
# Initial draft. It works on complete numeric samples but fails with NA values.
remove_outliers_initial <- function(x) {
  q <- quantile(x, c(0.25, 0.75)) # Estimate lower and upper quartiles.
  spread <- q[2] - q[1]          # Calculate the interquartile range.
  x[x >= q[1] - 1.5 * spread & x <= q[2] + 1.5 * spread] # Keep inliers.
}

# Final version. Each executable statement has its purpose documented.
remove_outliers <- function(x, k = 1.5, na.rm = TRUE) {
  if (!is.numeric(x) || !is.null(dim(x))) stop("x must be a numeric vector.") # Check shape/type.
  if (!is.numeric(k) || length(k) != 1L || !is.finite(k) || k < 0) stop("k must be a finite nonnegative scalar.") # Check multiplier.
  if (!is.logical(na.rm) || length(na.rm) != 1L || is.na(na.rm)) stop("na.rm must be TRUE or FALSE.") # Check option.
  if (any(is.infinite(x))) stop("Infinite observations are not supported.") # Do not silently discard infinities.
  if (!na.rm && anyNA(x)) stop("Missing values present; use na.rm = TRUE.") # Make missing-data policy explicit.
  observed <- which(!is.na(x)) # Retain the positions of observed values.
  y <- x[observed]             # Use only observed numbers for quartiles.
  if (!length(y)) return(list(clean = numeric(0), outliers = numeric(0),
    kept_indices = integer(0), outlier_indices = integer(0),
    missing_indices = which(is.na(x)), bounds = c(lower = NA_real_, upper = NA_real_))) # Return consistent empty output.
  quartiles <- quantile(y, c(0.25, 0.75), names = FALSE, type = 7) # Explicit base-R quartile definition.
  spread <- quartiles[2] - quartiles[1] # Measure central spread.
  bounds <- c(lower = quartiles[1] - k * spread, upper = quartiles[2] + k * spread) # Calculate fences.
  keep <- y >= bounds[1] & y <= bounds[2] # Include observations exactly on a fence.
  list(clean = y[keep], outliers = y[!keep], kept_indices = observed[keep],
    outlier_indices = observed[!keep], missing_indices = which(is.na(x)),
    bounds = bounds) # Return values and their original locations for auditing.
}
