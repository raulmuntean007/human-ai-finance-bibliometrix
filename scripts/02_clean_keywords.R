# Step 2. Merge spelling variants of the author keywords (field DE).
# Each line of data/synonyms.csv is: canonical;variant1;variant2;...
# Output: results/M.rds  (cleaned data used by all later steps)
M <- readRDS("results/M_raw.rds")

lines <- readLines("data/synonyms.csv")[-1]          # skip header
groups <- lapply(strsplit(lines, ";"), function(x) toupper(trimws(x)))

clean_kw <- function(field) {
  sapply(strsplit(field, ";"), function(kws) {
    kws <- toupper(trimws(kws))
    for (g in groups) kws[kws %in% g[-1]] <- g[1]
    paste(unique(kws[kws != ""]), collapse = ";")
  })
}
M$DE <- clean_kw(M$DE)

# Synonym vector in the "canonical;variant;..." format expected by thematicMap()
syn_vec <- sapply(groups, paste, collapse = ";")
saveRDS(syn_vec, "results/synonyms_vec.rds")
saveRDS(M, "results/M.rds")
message("Applied ", length(groups), " synonym groups (expected: 15).")
