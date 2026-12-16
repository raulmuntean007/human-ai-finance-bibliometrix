# Installs the packages used by the scripts. Run once: Rscript install.R
pkgs <- c("bibliometrix", "PRISMA2020", "knitr", "igraph", "ggplot2", "dplyr", "readr")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
# Record the exact versions used, for the reproducibility section of the site
writeLines(capture.output(sessionInfo()), "results/sessionInfo.txt")
