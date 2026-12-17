# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

source("Assignment_2/stock_utilities.R")
output_dir <- "Assignment_2/runtime_outputs"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
# Default is reproducible synthetic demonstration. Set options(bda400.source = "yahoo") for real data.
    selected_source <- getOption("bda400.source", "synthetic")
stocks <- load_stock_data("Assignment_2/portfolio.txt", "2025-01-01", "2025-12-31",
                           source = selected_source)
capture.output(display_stock_data(stocks), file = file.path(output_dir, "stock_display_R_log.txt"))
statistics_rows <- lapply(names(stocks), function(symbol) {
  frame <- stocks[[symbol]]
  result <- calculate_statistics(frame, 20)
  write.csv(frame, file.path(output_dir, paste0(symbol, "_OHLCV.csv")), row.names = FALSE)
  data.frame(Symbol = symbol, DataSource = unique(frame$DataSource), N = result$observations,
    Mean = result$mean, Mode = if (length(result$mode)) paste(result$mode, collapse = "; ") else "No repeated mode",
    Median = result$median, SampleSD = result$standard_deviation,
    LastSMA20 = tail(result$moving_average$SMA, 1))
})
write.csv(do.call(rbind, statistics_rows), file.path(output_dir, "statistics.csv"), row.names = FALSE)
png(file.path(output_dir, "closing_prices.png"), width = 1200, height = 800)
par(mfrow = c(length(stocks), 1), mar = c(3, 4, 3, 1))
for (symbol in names(stocks)) {
  frame <- stocks[[symbol]]; result <- calculate_statistics(frame)
  plot(frame$Date, frame$Close, type = "l", xlab = "Date", ylab = "Price",
    main = paste(symbol, unique(frame$DataSource)), col = "navy")
  lines(frame$Date, result$moving_average$SMA, col = "darkorange", lwd = 2)
  legend("topleft", c("Close", "SMA 20"), col = c("navy", "darkorange"), lty = 1, bty = "n")
}
dev.off()
capture.output(sessionInfo(), file = file.path(output_dir, "session_info.txt"))
