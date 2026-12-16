# Step 4. RQ1 - Is there a core of sources and authors?
library(bibliometrix); library(ggplot2)
M <- readRDS("results/M.rds")

# Bradford's law: three zones with equal numbers of documents
B <- bradford(M)
write.csv(B$table, "results/tables/bradford_zones.csv", row.names = FALSE)
print(table(B$table$Zone))                     # paper: 40 / 55 / 54 sources
ggsave("results/figures/bradford.png", B$graph, width = 8, height = 5, dpi = 200)

# Kolmogorov-Smirnov check of the Bradford distribution (paper: p = 0.0009)
freq <- B$table$Freq
expected <- cumsum(sort(freq, decreasing = TRUE)) / sum(freq)
observed <- log(seq_along(freq)) / log(length(freq))
print(suppressWarnings(ks.test(expected, observed)))

# Lotka's law (paper: beta = 4.09, R2 = 0.998)
L <- lotka(M)
write.csv(L$AuthorProd, "results/tables/lotka.csv", row.names = FALSE)
writeLines(c(paste("Beta =", round(L$Beta, 2)), paste("R2 =", round(L$R2, 3))),
           "results/tables/lotka_fit.txt")
png("results/figures/lotka.png", width = 1600, height = 1000, res = 200)
barplot(L$AuthorProd$Freq * 100, names.arg = L$AuthorProd$N.Articles,
        xlab = "Documents written", ylab = "% of authors", col = "steelblue")
dev.off()
