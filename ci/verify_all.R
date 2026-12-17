options(timeout = 180)
dir.create("ci_outputs", showWarnings = FALSE)
for (file in list.files(".", pattern = "\\.R$", recursive = TRUE, full.names = TRUE)) {
  if (!grepl("r-library|runtime_outputs", file)) parse(file = file)
}
cat("All R source files parsed successfully.\n")
source("Assignment_3/test_function.R")
source("Assignment_5/test_indicators.R")
source("Assignment_4/singh_harpreet_clean_sales_data.R")
clean <- read.csv("Assignment_4/runtime_outputs/sales_data_clean.csv")
reference <- read.csv("Assignment_4/independent_check_outputs/sales_data_clean.csv")
stopifnot(nrow(clean) == 407L, abs(sum(clean$Revenue) - 1106809.13) < 1e-7)
stopifnot(identical(clean$OrderID, reference$OrderID))
stopifnot(isTRUE(all.equal(clean$Revenue, reference$Revenue)))
stopifnot(length(intersect(clean$.SourceRow, read.csv("Assignment_4/runtime_outputs/sales_data_review.csv")$.SourceRow)) == 0L)
cat("Sales cleaning matches independent reference values.\n")
source("Assignment_2/stock_utilities.R")
demo <- load_stock_data("Assignment_2/portfolio.txt", "2025-01-01", "2025-12-31", "synthetic")
reference <- read.csv("Assignment_2/independent_check_outputs/synthetic_statistics.csv")
for (symbol in names(demo)) {
  actual <- calculate_statistics(demo[[symbol]])
  expected <- reference[reference$Symbol == symbol, ]
  stopifnot(abs(actual$mean - expected$Mean) < 1e-8,
    abs(actual$standard_deviation - expected$SampleSD) < 1e-8,
    abs(tail(actual$moving_average$SMA, 1) - expected$LastSMA20) < 1e-8)
}
cat("Synthetic stock statistics agree with independent reference.\n")
rmarkdown::render("Assignment_1/script_documentation.Rmd", quiet = TRUE)
cat("R Markdown knitted successfully with executable assertions.\n")

# Record the true provider outcome; do not substitute synthetic data for a failed provider.
history <- NULL
provider_errors <- character(0)
for (provider in c("yahoo", "stooq")) {
  attempt <- tryCatch(load_stock_data("Assignment_2/portfolio.txt", "2025-01-01", "2025-12-31", provider),
    error = function(e) { provider_errors <<- c(provider_errors, paste(provider, conditionMessage(e))); NULL })
  if (!is.null(attempt) && length(attempt) == 3L && !length(attr(attempt, "errors"))) {
    history <- attempt
    cat("Historical data provider:", provider, "\n")
    break
  }
}
writeLines(provider_errors, "ci_outputs/provider_attempts.txt")
if (is.null(history)) stop("No complete genuine historical portfolio could be downloaded.")
combined <- do.call(rbind, history); rownames(combined) <- NULL
write.csv(combined, "data/historical_ohlcv.csv", row.names = FALSE)
writeLines(c(paste("Retrieved UTC:", format(Sys.time(), tz = "UTC", usetz = TRUE)),
             paste("Source:", unique(combined$DataSource)),
             "Price basis is supplied by the named provider; synthetic data are a separate fixture."),
           "data/HISTORICAL_PROVENANCE.txt")
options(bda400.source = "snapshot")
source("Assignment_2/run_preliminary.R")
cat("Historical stock statistics, display log and price chart generated.\n")

# Check dashboard aggregation, indicator alignment and the server's initial output.
local({
  old <- getwd(); setwd("Assignment_6"); on.exit(setwd(old))
  source("dashboard_helpers.R", local = TRUE)
  frame <- read.csv("../data/historical_ohlcv.csv", stringsAsFactors = FALSE)
  frame$Date <- as.Date(frame$Date)
  frame <- frame[frame$Symbol == "AAPL", ]
  weekly <- aggregate_ohlcv(frame, "Weekly")
  monthly <- aggregate_ohlcv(frame, "Monthly")
  stopifnot(sum(weekly$Volume) == sum(frame$Volume), sum(monthly$Volume) == sum(frame$Volume))
  stopifnot(all(weekly$High >= pmax(weekly$Open, weekly$Close)), all(weekly$Low <= pmin(weekly$Open, weekly$Close)))
  for (interval in c("Daily", "Weekly", "Monthly")) {
    result <- calculate_dashboard(frame, interval, 5, 10, 5)
    stopifnot(nrow(result) > 0, all(result$Signal %in% c("Buy", "Sell", "Hold")))
  }
})
cat("Dashboard OHLCV aggregation and indicator alignment checks passed.\n")
capture.output(sessionInfo(), file = "ci_outputs/session_info.txt")
packages <- c("quantmod", "TTR", "dplyr", "shiny", "ggplot2", "rmarkdown", "knitr")
write.csv(data.frame(Package = packages, Version = vapply(packages,
  function(x) as.character(packageVersion(x)), character(1))), "ci_outputs/package_versions.csv", row.names = FALSE)
writeLines("PASS: parsing, outlier tests, nine indicator groups, sales cleaning cross-check, synthetic statistics cross-check, R Markdown, real historical data, dashboard aggregation.", "ci_outputs/verification_status.txt")
cat("All core R verification checks passed.\n")
