# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

stdev <- function(data) {
  validate_series(data)
  data_mean <- sum(data) / length(data)
  differences <- data - data_mean
  squared_differences <- differences ^ 2
  variance <- sum(squared_differences) / length(data) # Population divisor n, not n-1.
  sqrt(variance)
}
