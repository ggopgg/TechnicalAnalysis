# AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Run from the package root. The provided dataset contains no Region or CustomerID columns.
if (!requireNamespace("dplyr", quietly = TRUE)) stop("Install dplyr using setup_packages.R.")
library(dplyr)
input_path <- "Assignment_4/sales_data_dirty.csv"
output_dir <- "Assignment_4/runtime_outputs"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Read original columns without altering names; blank strings become missing values.
raw <- read.csv(input_path, stringsAsFactors = FALSE, na.strings = c("", "NA"),
                check.names = FALSE)
required <- c("OrderID", "Product", "Quantity", "Price", "Customer")
if (!identical(names(raw), required)) stop("Unexpected input columns.")
if (!all(vapply(raw[c("OrderID", "Quantity", "Price")], is.numeric, logical(1)))) {
  stop("OrderID, Quantity and Price must be numeric.")
}
raw$.SourceRow <- seq_len(nrow(raw))

# Identify exact duplicates using only original fields, before adding audit columns.
is_duplicate <- duplicated(raw[required])
duplicates <- raw[is_duplicate, , drop = FALSE]
dedup <- raw[!is_duplicate, , drop = FALSE]

# Repeated IDs with different original values are conflicts; retain neither as authoritative.
conflicting_ids <- dedup %>% count(OrderID) %>% filter(n > 1L) %>% pull(OrderID)
normalised <- dedup %>%
  mutate(Product = trimws(as.character(Product)),
         Product = na_if(Product, ""),
         Product = case_when(
           is.na(Product) ~ "Unknown",
           tolower(Product) == "widget" ~ "Widget",
           tolower(Product) == "gadget" ~ "Gadget",
           tolower(Product) == "thingamajig" ~ "Thingamajig",
           TRUE ~ Product),
         Customer = na_if(tolower(trimws(Customer)), ""),
         Reason = case_when(
           OrderID %in% conflicting_ids ~ "conflicting_order_id",
           is.na(OrderID) | !is.finite(OrderID) | OrderID <= 0 | OrderID != floor(OrderID) ~ "invalid_order_id",
           is.na(Quantity) ~ "missing_quantity",
           !is.finite(Quantity) | Quantity <= 0 | Quantity != floor(Quantity) ~ "nonpositive_or_invalid_quantity",
           Quantity > 500 ~ "extreme_quantity_review",
           is.na(Price) | !is.finite(Price) | Price < 0 ~ "invalid_price",
           is.na(Customer) ~ "missing_customer",
           TRUE ~ NA_character_))

# Missing quantities are not imputed: an invented quantity would invent revenue.
review <- normalised %>% filter(!is.na(Reason))
clean <- normalised %>% filter(is.na(Reason)) %>%
  mutate(Revenue = round(Quantity * Price, 2),
         QuantityFlag = if_else(Quantity == 100, "bulk_order_review", ""),
         PriceFlag = if_else(Price >= 300, "high_price_review", "")) %>%
  select(all_of(required), Revenue, QuantityFlag, PriceFlag, .SourceRow)

# All exclusions have a reason; the >500 limit is a provisional review policy, not a proven error.
stopifnot(nrow(raw) == nrow(duplicates) + nrow(review) + nrow(clean))
stopifnot(!anyDuplicated(clean$OrderID), !anyNA(clean[required]))
stopifnot(all(clean$Quantity > 0 & clean$Quantity <= 500))
stopifnot(all(clean$Price >= 0), all(clean$Customer == tolower(trimws(clean$Customer))))

write.csv(clean, file.path(output_dir, "sales_data_clean.csv"), row.names = FALSE, na = "")
write.csv(review, file.path(output_dir, "sales_data_review.csv"), row.names = FALSE, na = "")
write.csv(duplicates, file.path(output_dir, "exact_duplicates_removed.csv"), row.names = FALSE, na = "")
capture.output({
  cat("BEFORE\n"); print(dim(raw[required])); print(summary(raw[required]))
  print(colSums(is.na(raw[required]))); print(table(raw$Product, useNA = "ifany"))
  cat("\nAFTER\n"); print(dim(clean)); print(summary(clean[required]))
  print(colSums(is.na(clean[required]))); print(table(clean$Product, useNA = "ifany"))
  cat("\nQUARANTINE REASONS\n"); print(table(review$Reason))
  cat("Exact duplicates:", nrow(duplicates), "\nClean rows:", nrow(clean), "\n")
  cat("Retained-order revenue:", format(sum(clean$Revenue), nsmall = 2), "\n")
  print(sessionInfo())
}, file = file.path(output_dir, "before_after_R_log.txt"))
message("Cleaning completed. Review runtime_outputs before submission.")
