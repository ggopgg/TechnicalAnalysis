# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Launch from the project root with shiny::runApp("Assignment_6").
# Shiny evaluates app.R with Assignment_6 as its working directory.
if (dir.exists("../r-library")) .libPaths(c(normalizePath("../r-library"), .libPaths()))
library(shiny)
library(ggplot2)
source("dashboard_helpers.R", local = TRUE)

ui <- fluidPage(
  titlePanel("Portfolio Technical Analysis"),
  sidebarLayout(
    sidebarPanel(
      selectInput("source", "Data source", c("Saved historical data" = "snapshot", "Yahoo Finance" = "yahoo", "Stooq" = "stooq", "Synthetic demonstration" = "synthetic"), selected = if (file.exists("../data/historical_ohlcv.csv")) "snapshot" else "synthetic"),
      selectInput("symbol", "Stock symbol", c("AAPL", "MSFT", "GOOGL")),
      dateRangeInput("dates", "Display date range", start = "2025-01-01", end = "2025-12-31"),
      actionButton("refresh", "Load data"),
      selectInput("timeframe", "Time frame", c("Daily", "Weekly", "Monthly")),
      selectInput("chart", "Price chart", c("Line", "Area", "Candlestick")),
      checkboxGroupInput("indicators", "Indicators", c("Moving averages", "RSI", "MACD"), selected = c("Moving averages", "RSI", "MACD")),
      numericInput("short", "Short SMA periods", value = 20, min = 1, max = 100, step = 1),
      numericInput("long", "Long SMA periods", value = 50, min = 2, max = 250, step = 1),
      numericInput("rsi_period", "RSI periods", value = 14, min = 2, max = 50, step = 1),
      checkboxInput("show_signals", "Show crossover annotations", TRUE),
      downloadButton("download", "Download displayed data")
    ),
    mainPanel(
      textOutput("source_status"),
      p("Signals mark a change in the moving-average relationship. They do not estimate returns or guarantee an outcome."),
      plotOutput("price_plot", height = "420px"),
      conditionalPanel("input.indicators && input.indicators.indexOf('RSI') >= 0", plotOutput("rsi_plot", height = "210px")),
      conditionalPanel("input.indicators && input.indicators.indexOf('MACD') >= 0", plotOutput("macd_plot", height = "230px")),
      h4("Recent observations"), tableOutput("recent"),
      h4("Data and indicator notes"),
      p("Indicators use all loaded history before the display window is selected. Weekly and monthly bars aggregate Open, High, Low, Close and Volume. RSI and MACD have separate axes because they use different units from price."),
      p("Synthetic data are fictional, including exchange holidays. Historical data preserve the named provider's price basis. Yahoo uses unadjusted Close; the saved snapshot retains its provider label.")
    )
  )
)

server <- function(input, output, session) {
  # Fetch a stable history only when requested; visual controls do not re-download it.
  loaded <- eventReactive(input$refresh, {
    req(input$dates)
    validate(need(input$dates[1] <= input$dates[2], "Select an increasing date range."))
    tryCatch({
      # Fetch warm-up history for long moving averages, including weekly/monthly views.
      temporary_portfolio <- tempfile(fileext = ".txt")
      on.exit(unlink(temporary_portfolio), add = TRUE)
      writeLines(input$symbol, temporary_portfolio)
      x <- load_stock_data(temporary_portfolio, input$dates[1] - 800, input$dates[2],
        source = input$source, demo_file = "../data/synthetic_ohlcv.csv", history_file = "../data/historical_ohlcv.csv")
      list(data = x[[input$symbol]], symbol = input$symbol, source = input$source,
           requested_start = input$dates[1] - 800, requested_end = input$dates[2])
    }, error = function(e) list(error = conditionMessage(e)))
  }, ignoreNULL = FALSE)

  calculated <- reactive({
    item <- loaded()
    validate(need(is.null(item$error), if (is.null(item$error)) "" else item$error))
    validate(need(identical(item$symbol, input$symbol) && identical(item$source, input$source),
                  "Click Load data to apply the new symbol or source."))
    validate(need(input$dates[2] <= item$requested_end, "Click Load data to extend the loaded date range."))
    validate(need(input$dates[1] >= item$requested_start, "Click Load data to request earlier history."))
    validate(need(is.finite(input$short) && is.finite(input$long) && input$short < input$long,
                  "Short SMA must be smaller than long SMA."))
    validate(need(input$short %% 1 == 0 && input$long %% 1 == 0 && input$rsi_period %% 1 == 0,
                  "Indicator periods must be integers."))
    df <- calculate_dashboard(item$data, input$timeframe, input$short, input$long, input$rsi_period)
    # Hide partial bars extending beyond the selected end; indicators were already calculated.
    df <- df[df$Date >= input$dates[1] & df$Date <= input$dates[2], , drop = FALSE]
    validate(need(nrow(df) > 0, "No observations in this date range. Synthetic data cover 2025 only."))
    df
  })

  output$source_status <- renderText({
    df <- calculated()
    insufficient <- if (all(is.na(df$LongMA))) " Not enough loaded bars for the long SMA in this time frame." else ""
    paste(unique(df$DataSource), "|", input$symbol, "|", nrow(df), "displayed bars.", insufficient)
  })

  output$price_plot <- renderPlot({
    df <- calculated()
    p <- ggplot(df, aes(Date, Close))
    if (input$chart == "Line") p <- p + geom_line(colour = "#174B74", linewidth = 0.6)
    if (input$chart == "Area") p <- p + geom_area(fill = "#D8E8F2") + geom_line(colour = "#174B74")
    if (input$chart == "Candlestick") {
      half_width <- if (input$timeframe == "Daily") 0.32 else if (input$timeframe == "Weekly") 2 else 8
      df$xmin <- df$Date - half_width; df$xmax <- df$Date + half_width
      df$ymin <- pmin(df$Open, df$Close); df$ymax <- pmax(df$Open, df$Close)
      p <- ggplot(df, aes(Date, Close)) +
        geom_linerange(aes(ymin = Low, ymax = High, colour = Close >= Open)) +
        geom_rect(aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax, fill = Close >= Open), inherit.aes = FALSE) +
        scale_colour_manual(values = c("TRUE" = "#20704A", "FALSE" = "#B7443E"), guide = "none") +
        scale_fill_manual(values = c("TRUE" = "#20704A", "FALSE" = "#B7443E"), guide = "none")
    }
    if ("Moving averages" %in% input$indicators) p <- p +
      geom_line(aes(y = ShortMA, linetype = "Short SMA"), colour = "#D9822B", na.rm = TRUE) +
      geom_line(aes(y = LongMA, linetype = "Long SMA"), colour = "#704898", na.rm = TRUE)
    if (input$show_signals) {
      signals <- df[df$Signal != "Hold", , drop = FALSE]
      p <- p + geom_point(data = signals, aes(shape = Signal), size = 3) +
        geom_text(data = signals, aes(label = Signal), vjust = -0.8, size = 3)
    }
    p + labs(title = paste(input$symbol, input$timeframe), y = "Price", x = NULL, linetype = NULL) +
      theme_minimal(base_size = 12) + theme(legend.position = "bottom")
  })

  output$rsi_plot <- renderPlot({
    ggplot(calculated(), aes(Date, RSI)) + geom_line(colour = "#704898", na.rm = TRUE) +
      geom_hline(yintercept = c(30, 70), linetype = "dashed", colour = "grey50") +
      coord_cartesian(ylim = c(0, 100)) + labs(x = NULL, y = "RSI (0-100)") + theme_minimal()
  })
  output$macd_plot <- renderPlot({
    ggplot(calculated(), aes(Date)) + geom_col(aes(y = Histogram), fill = "grey70") +
      geom_line(aes(y = MACD, colour = "MACD")) +
      geom_line(aes(y = MACDSignal, colour = "Signal")) +
      scale_colour_manual(values = c("MACD" = "#174B74", "Signal" = "#D9822B")) +
      labs(x = NULL, y = "MACD (price units)", colour = NULL) + theme_minimal() +
      theme(legend.position = "bottom")
  })
  output$recent <- renderTable({
    recent <- tail(calculated()[c("Date", "Open", "High", "Low", "Close", "Volume", "Signal")], 10)
    recent$Date <- format(recent$Date, "%Y-%m-%d")
    recent
  }, digits = 2)
  output$download <- downloadHandler(
    filename = function() paste0(input$symbol, "_", tolower(input$timeframe), "_dashboard.csv"),
    content = function(file) write.csv(calculated(), file, row.names = FALSE, na = "")
  )
}

shinyApp(ui, server)
