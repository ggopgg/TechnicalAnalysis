# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Functions are sourced from the project root; no packages are attached globally.
load_stock_data <- function(portfolio_file, from, to,
                            source = c("yahoo", "stooq", "snapshot", "synthetic"),
                            demo_file = "data/synthetic_ohlcv.csv",
                            history_file = "data/historical_ohlcv.csv") {
  source <- match.arg(source)
  from <- as.Date(from); to <- as.Date(to)
  if (length(from) != 1L || length(to) != 1L || is.na(from) || is.na(to) || from > to) {
    stop("Provide a valid increasing date range.")
  }
  symbols <- unique(toupper(trimws(readLines(portfolio_file, warn = FALSE))))
  symbols <- symbols[nzchar(symbols) & !startsWith(symbols, "#")]
  if (!length(symbols)) stop("The portfolio contains no symbols.")
  if (any(!grepl("^[A-Z0-9.^=-]+$", symbols))) stop("Invalid symbol syntax.")
  result <- list(); errors <- character(0)
  if (source %in% c("synthetic", "snapshot")) {
    demo <- read.csv(if (source == "synthetic") demo_file else history_file, stringsAsFactors = FALSE)
    demo$Date <- as.Date(demo$Date)
  } else if (source == "yahoo" && !requireNamespace("quantmod", quietly = TRUE)) stop("Install quantmod.")
  for (symbol in symbols) {
    item <- tryCatch({
      if (source %in% c("synthetic", "snapshot")) {
        frame <- demo[demo$Symbol == symbol & demo$Date >= from & demo$Date <= to, ]
      } else if (source == "stooq") {
        url <- paste0("https://stooq.com/q/d/l/?s=", tolower(symbol), ".us&i=d&d1=",
                      format(from, "%Y%m%d"), "&d2=", format(to, "%Y%m%d"))
        f <- read.csv(url, stringsAsFactors = FALSE)
        if (!all(c("Date", "Open", "High", "Low", "Close", "Volume") %in% names(f))) stop("Stooq returned no usable OHLCV data.")
        frame <- data.frame(Symbol = symbol, Date = as.Date(f$Date),
          Open = f$Open, High = f$High, Low = f$Low, Close = f$Close, Volume = f$Volume,
          Adjusted = f$Close, DataSource = "Stooq daily OHLCV (provider price basis)")
      } else {
        # Yahoo's upper endpoint is exclusive, so add one calendar day.
        series <- quantmod::getSymbols(symbol, src = "yahoo", from = from,
                      to = to + 1, auto.assign = FALSE)
        frame <- data.frame(Symbol = symbol, Date = as.Date(zoo::index(series)),
          Open = as.numeric(quantmod::Op(series)), High = as.numeric(quantmod::Hi(series)),
          Low = as.numeric(quantmod::Lo(series)), Close = as.numeric(quantmod::Cl(series)),
          Volume = as.numeric(quantmod::Vo(series)), Adjusted = as.numeric(quantmod::Ad(series)),
          DataSource = "Yahoo Finance via quantmod")
      }
      if (!nrow(frame)) stop("No data returned for the selected range.")
      if (anyDuplicated(frame$Date)) stop("Duplicated observation dates.")
      if (anyNA(frame[c("Date", "Open", "High", "Low", "Close", "Volume")])) stop("Missing OHLCV observations; review the source.")
      if (any(!is.finite(as.matrix(frame[c("Open", "High", "Low", "Close", "Volume")])))) stop("Non-finite OHLCV observations.")
      if (any(frame$High < pmax(frame$Open, frame$Close)) ||
          any(frame$Low > pmin(frame$Open, frame$Close)) || any(frame$Volume < 0)) stop("Invalid OHLCV relationships.")
      frame[order(frame$Date), , drop = FALSE]
    }, error = function(e) { errors[symbol] <<- conditionMessage(e); NULL })
    if (!is.null(item)) result[[symbol]] <- item
  }
  attr(result, "errors") <- errors
  if (length(errors)) warning(paste(names(errors), errors, sep = ": ", collapse = "; "))
  if (!length(result)) stop("No symbols loaded. Check the source, dates, and connection.")
  result
}

calculate_statistics <- function(stock, window = 20L) {
  if (!is.data.frame(stock) || !all(c("Close", "Date") %in% names(stock))) stop("Missing stock columns.")
  price <- stock$Close
  if (!is.numeric(price) || !length(price) || any(!is.finite(price))) stop("Close must be finite numeric data.")
  if (length(window) != 1L || !is.numeric(window) || !is.finite(window) || window < 1 || window != floor(window)) stop("Invalid moving-average window.")
  counts <- table(price)
  # For continuous observations, a unique maximum frequency of one means no useful mode.
  modes <- if (max(counts) > 1L) as.numeric(names(counts)[counts == max(counts)]) else numeric(0)
  moving_average <- rep(NA_real_, length(price))
  if (length(price) >= window) {
    if (!requireNamespace("TTR", quietly = TRUE)) stop("Install TTR.")
    moving_average <- as.numeric(TTR::SMA(price, n = window))
  }
  list(mean = mean(price), mode = modes, median = median(price),
       standard_deviation = if (length(price) > 1L) sd(price) else NA_real_,
       moving_average = data.frame(Date = stock$Date, SMA = moving_average),
       window = window, observations = length(price))
}

display_stock_data <- function(stocks, rows = 6L) {
  for (symbol in names(stocks)) {
    cat("\nSYMBOL:", symbol, "\nSOURCE:", unique(stocks[[symbol]]$DataSource), "\n")
    print(head(stocks[[symbol]], rows)); print(tail(stocks[[symbol]], rows))
    summary_result <- calculate_statistics(stocks[[symbol]])
    print(summary_result[c("mean", "mode", "median", "standard_deviation", "observations")])
  }
  invisible(stocks)
}
