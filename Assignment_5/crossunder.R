# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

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
