# Step 6. RQ2 and RQ4 - Keyword co-occurrence and co-citation networks.
# Louvain clustering, association normalisation; exported to Pajek for redrawing.
library(bibliometrix); library(igraph)
M <- readRDS("results/M.rds")

save_net <- function(net, name, n) {
  png(file.path("results/figures", paste0(name, ".png")), width = 2000, height = 1600, res = 200)
  P <- networkPlot(net, n = n, normalize = "association", cluster = "louvain",
                   type = "fruchterman", labelsize = 0.8, size.cex = TRUE,
                   remove.isolates = TRUE, verbose = TRUE, Title = "")
  dev.off()
  write.csv(P$cluster_res, file.path("results/tables", paste0(name, "_clusters.csv")),
            row.names = FALSE)
  write_graph(P$graph, file.path("results", paste0(name, ".net")), format = "pajek")
  P
}

# Co-occurrence of the 33 most frequent author keywords (paper: 7 clusters)
KW <- biblioNetwork(M, analysis = "co-occurrences", network = "author_keywords", sep = ";")
save_net(KW, "keyword_cooccurrence", n = 33)

# Co-citation of the 42 most cited references (paper: 5 schools of thought)
CC <- biblioNetwork(M, analysis = "co-citation", network = "references", sep = ";")
save_net(CC, "cocitation", n = 42)
