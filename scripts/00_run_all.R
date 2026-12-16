# Runs the whole pipeline, in order. Usage (from the repository root):
#   Rscript scripts/00_run_all.R
steps <- c("01_import.R", "02_clean_keywords.R", "03_main_info.R", "04_bradford_lotka.R",
           "05_thematic.R", "06_networks.R", "07_countries.R", "08_prisma.R")
for (s in steps) {
  message("==> ", s)
  source(file.path("scripts", s), echo = FALSE, local = new.env())
}
writeLines(capture.output(sessionInfo()), "results/sessionInfo.txt")
message("Done. Results are in results/tables and results/figures.")
