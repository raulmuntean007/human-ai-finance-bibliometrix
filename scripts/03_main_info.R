# Step 3. Main information about the dataset (Table I).
library(bibliometrix)
M <- readRDS("results/M.rds")
res <- biblioAnalysis(M, sep = ";")
S <- summary(res, k = 10, pause = FALSE, verbose = FALSE)
write.csv(S$MainInformationDF, "results/tables/main_info.csv", row.names = FALSE)
write.csv(S$MostRelSources,     "results/tables/top_sources.csv", row.names = FALSE)
write.csv(S$AnnualProduction,   "results/tables/annual_production.csv", row.names = FALSE)
saveRDS(res, "results/biblioAnalysis.rds")
