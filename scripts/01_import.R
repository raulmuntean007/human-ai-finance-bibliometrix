# Step 1. Import the Scopus export into a bibliometrix data frame.
# Input : data/scopus.csv  (Scopus CSV export, all available information)
# Output: results/M_raw.rds
library(bibliometrix)
dir.create("results/tables", recursive = TRUE, showWarnings = FALSE)
dir.create("results/figures", recursive = TRUE, showWarnings = FALSE)

M <- convert2df(file = "data/scopus.csv", dbsource = "scopus", format = "csv")

# Keep the same time window as the search protocol (the query already filters it;
# this line only guards against a wider export).
M <- M[M$PY >= 2015 & M$PY <= 2024, ]

# Completeness of the metadata (Fig. 2 of the paper)
miss <- missingData(M)
write.csv(miss$mandatoryTags, "results/tables/completeness.csv", row.names = FALSE)

# Ids of the included records (shareable, unlike the full export)
ids <- data.frame(EID = if ("EID" %in% names(M)) M$EID else NA, DOI = M$DI, TI = M$TI)
write.csv(ids, "data/included_ids.csv", row.names = FALSE)

saveRDS(M, "results/M_raw.rds")
message("Imported ", nrow(M), " documents (expected: 164).")
