# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Validate synthetic sales and return product totals.
summarise_sales <- function(data) {
  required <- c("Product", "Quantity", "Price")
  if (!is.data.frame(data) || !all(required %in% names(data))) {
    stop("Supply a data frame with Product, Quantity, and Price.")
  }
  if (!nrow(data)) stop("Supply at least one order.")
  if (!is.numeric(data$Quantity) || !is.numeric(data$Price)) {
    stop("Quantity and Price must be numeric.")
  }
  if (anyNA(data[required]) || any(!is.finite(data$Quantity)) ||
      any(!is.finite(data$Price)) || any(data$Quantity <= 0) ||
      any(data$Price < 0) || any(!nzchar(trimws(as.character(data$Product))))) {
    stop("Missing labels or invalid quantity/price.")
  }
  data$Revenue <- data$Quantity * data$Price
  result <- aggregate(cbind(Quantity, Revenue) ~ Product, data, sum)
  result$Revenue <- round(result$Revenue, 2)
  result[order(result$Product), , drop = FALSE]
}
