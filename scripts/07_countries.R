# Step 7. RQ5 - Country production and collaboration.
library(bibliometrix)
M <- readRDS("results/M.rds")
M <- metaTagExtraction(M, Field = "AU_CO", sep = ";")

prod <- as.data.frame(sort(table(unlist(strsplit(M$AU_CO, ";"))), decreasing = TRUE))
names(prod) <- c("Country", "Documents")
write.csv(prod, "results/tables/country_production.csv", row.names = FALSE)

intl <- mean(sapply(strsplit(M$AU_CO, ";"), function(x) length(unique(x)) > 1))
writeLines(sprintf("International co-authorship: %.2f%%", 100 * intl),
           "results/tables/international_coauthorship.txt")   # paper: 20.73%

CO <- biblioNetwork(M, analysis = "collaboration", network = "countries", sep = ";")
png("results/figures/country_collaboration.png", width = 2000, height = 1600, res = 200)
networkPlot(CO, n = 20, type = "circle", size.cex = TRUE, labelsize = 0.9,
            remove.isolates = TRUE, Title = "")
dev.off()
