# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

crossunder <- function(arr1, arr2) {
  validate_series(arr1, allow_na = TRUE); validate_series(arr2, allow_na = TRUE)
  if (length(arr1) != length(arr2)) stop("Both arrays should have the same length.")
  signals <- rep(FALSE, length(arr1))
  if (length(arr1) > 1L) for (i in 2:length(arr1)) {
    values <- c(arr1[i - 1L], arr1[i], arr2[i - 1L], arr2[i])
    if (!anyNA(values)) signals[i] <- arr1[i] < arr2[i] && arr1[i - 1L] >= arr2[i - 1L]
  }
  signals
}
