# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

source("../Assignment_2/stock_utilities.R", local = TRUE)
source("../Assignment_5/load_indicators.R", local = TRUE)

aggregate_ohlcv <- function(frame, timeframe = "Daily") {
  if (timeframe == "Daily") return(frame)
  key <- if (timeframe == "Weekly") as.Date(cut(frame$Date, "week", start.on.monday = TRUE)) else as.Date(format(frame$Date, "%Y-%m-01"))
  groups <- split(seq_len(nrow(frame)), as.character(key))
  result <- lapply(groups, function(i) {
    f <- frame[i, , drop = FALSE]
    data.frame(Symbol = f$Symbol[1], Date = tail(f$Date, 1),
      Open = f$Open[1], High = max(f$High), Low = min(f$Low), Close = tail(f$Close, 1),
      Volume = sum(f$Volume), Adjusted = tail(f$Adjusted, 1), DataSource = f$DataSource[1])
  })
  result <- do.call(rbind, result); rownames(result) <- NULL
  result[order(result$Date), , drop = FALSE]
}

calculate_dashboard <- function(frame, timeframe, short, long, rsi_period) {
  if (short >= long) stop("Short MA must be smaller than long MA.")
  df <- aggregate_ohlcv(frame, timeframe)
  padded_sma <- function(x, n) if (length(x) < n) rep(NA_real_, length(x)) else c(rep(NA_real_, n - 1L), sma(x, n))
  df$ShortMA <- padded_sma(df$Close, short)
  df$LongMA <- padded_sma(df$Close, long)
  df$RSI <- rsi(df$Close, rsi_period)
  m <- macd(df$Close, 12, 26, 9)
  df$MACD <- m$macd_line; df$MACDSignal <- m$signal_line; df$Histogram <- m$histogram
  df$Signal <- ifelse(crossover(df$ShortMA, df$LongMA), "Buy",
                     ifelse(crossunder(df$ShortMA, df$LongMA), "Sell", "Hold"))
  df
}
