# Human–AI Decisions in Financial Markets: a reproducible bibliometrix analysis (2015–2024)

Supplementary material for the paper *"The Intellectual and Conceptual Structure of Research on
Human–AI Decisions in Financial Markets: A Bibliometrix Analysis (2015–2024)"*
(R. Muntean, Methodology of Research, AIDC, West University of Timișoara, 2026).

- **Website with the main findings:** https://<your-github-user>.github.io/human-ai-finance-bibliometrix/
- **Data source:** Scopus (protected database, the raw export is not redistributed, see `data/README.md`)
- **Tools:** R ≥ 4.3, bibliometrix 5.x, PRISMA2020, knitr; website built with Quarto

## Repository layout

| Path | Content |
|---|---|
| `install.R` | installs the R packages used (run once) |
| `data/README.md` | the exact Scopus query, the search date and the reference values to check your export against |
| `data/synonyms.csv` | the 15 synonym groups used to clean the author keywords |
| `scripts/00_run_all.R` | runs every step below, in order |
| `scripts/01_import.R` | imports the Scopus CSV with `convert2df()` and saves `results/M.rds` |
| `scripts/02_clean_keywords.R` | merges author-keyword variants using `data/synonyms.csv` |
| `scripts/03_main_info.R` | main information table (Table I) |
| `scripts/04_bradford_lotka.R` | RQ1: Bradford's law and Lotka's law |
| `scripts/05_thematic.R` | RQ2–RQ3: thematic map and thematic evolution |
| `scripts/06_networks.R` | RQ2 and RQ4: keyword co-occurrence and co-citation networks (also exported to Pajek) |
| `scripts/07_countries.R` | RQ5: country production and collaboration |
| `scripts/08_prisma.R` | PRISMA 2020 flow numbers and flow diagram |
| `results/` | tables (`.csv`) and figures (`.png`) produced by the scripts |
| `index.qmd`, `site/` | Quarto website (methodology, results, PRISMA, how to reproduce) |

## How to reproduce

1. Install R (≥ 4.3) and, optionally, RStudio or Positron.
2. Clone this repository and open it as the working directory.
3. `Rscript install.R`
4. Run the Scopus query from `data/README.md`, export **all** records as CSV with
   *all available information* and save the file as `data/scopus.csv`.
5. `Rscript scripts/00_run_all.R`
6. Compare `results/tables/main_info.csv` with the reference values in `data/README.md`.

Each script is documented step by step in its header comments. The analyses are run
from code, not from biblioshiny, so every parameter (thresholds, number of nodes,
clustering algorithm, normalisation) is visible and fixed.

## Website

The site pages are in `site/` and the configuration in `_quarto.yml`. The GitHub Action in `.github/workflows/publish.yml`
renders them with Quarto and publishes them to GitHub Pages on every push to `main`
(Settings → Pages → Source: *GitHub Actions*). To preview locally: `quarto preview`.
