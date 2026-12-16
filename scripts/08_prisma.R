# Step 8. PRISMA 2020 flow (identification -> screening -> included).
library(knitr)
flow <- data.frame(
  Stage  = c("Records identified (Scopus, final query, 11 Nov 2026)",
             "Duplicates removed", "Records screened (title + author keywords)",
             "Records excluded (not a financial context)", "Studies included in the analysis"),
  n      = c(256, 2, 254, 90, 164)
)
write.csv(flow, "results/tables/prisma_flow.csv", row.names = FALSE)
writeLines(kable(flow, format = "pipe"), "results/tables/prisma_flow.md")

if (requireNamespace("PRISMA2020", quietly = TRUE)) {
  library(PRISMA2020)
  tmpl <- read.csv(system.file("extdata", "PRISMA.csv", package = "PRISMA2020"))
  set <- function(d, key, val) { d$n[d$data == key] <- val; d }
  tmpl <- set(tmpl, "database_results", 256)
  tmpl <- set(tmpl, "duplicates", 2)
  tmpl <- set(tmpl, "records_screened", 254)
  tmpl <- set(tmpl, "records_excluded", 90)
  tmpl <- set(tmpl, "new_studies", 164)
  d  <- PRISMA_data(tmpl)
  pf <- PRISMA_flowdiagram(d, interactive = FALSE, previous = FALSE, other = FALSE)
  PRISMA_save(pf, filename = "results/figures/prisma.png", filetype = "PNG", overwrite = TRUE)
}
