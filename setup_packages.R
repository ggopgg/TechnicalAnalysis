# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Run with the working directory set to this project root.
project_library <- file.path(getwd(), "r-library")
dir.create(project_library, showWarnings = FALSE)
.libPaths(c(project_library, .libPaths()))
packages <- c("quantmod", "TTR", "dplyr", "shiny", "ggplot2", "rmarkdown", "knitr")
missing_packages <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages)) {
  install.packages(missing_packages, repos = "https://cloud.r-project.org")
}
print(data.frame(Package = packages,
  Version = vapply(packages, function(x) as.character(packageVersion(x)), character(1))))
sessionInfo()
