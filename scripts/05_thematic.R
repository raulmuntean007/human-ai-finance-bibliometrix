# Step 5. RQ2-RQ3 - Thematic map and thematic evolution (author keywords).
library(bibliometrix); library(ggplot2)
M   <- readRDS("results/M.rds")
syn <- readRDS("results/synonyms_vec.rds")

TM <- thematicMap(M, field = "DE", n = 250, minfreq = 5, stemming = FALSE,
                  size = 0.5, n.labels = 3, repel = TRUE, synonyms = syn,
                  cluster = "walktrap")
write.csv(TM$clusters, "results/tables/thematic_map_clusters.csv", row.names = FALSE)
ggsave("results/figures/thematic_map.png", TM$map, width = 9, height = 7, dpi = 200)

# Three periods: 2015-2020, 2021-2023, 2024 (cut points are the last year of each period)
TE <- thematicEvolution(M, field = "DE", years = c(2020, 2023), n = 250,
                        minFreq = 2, synonyms = syn)
saveRDS(TE, "results/thematic_evolution.rds")
write.csv(TE$Edges, "results/tables/thematic_evolution_edges.csv", row.names = FALSE)
# plotThematicEvolution() returns an interactive Sankey (networkD3); save it as HTML
if (requireNamespace("htmlwidgets", quietly = TRUE)) {
  p <- plotThematicEvolution(TE$Nodes, TE$Edges)
  htmlwidgets::saveWidget(p, file.path(getwd(), "results/figures/thematic_evolution.html"),
                          selfcontained = TRUE)
}
