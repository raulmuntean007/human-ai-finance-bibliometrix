# Data

The raw data come from **Scopus** (Elsevier), a subscription database accessed through the
university network. The export cannot be redistributed, so it is **not** included here.
To reproduce the dataset, run the query below and save the export as `data/scopus.csv`.

## Search protocol

- **Database:** Scopus, Advanced search
- **Date of the final search:** 11 November 2026
- **Iterations:** 4, from 1,630 records (broad query) to 256 records (final query)
- **Filters:** publication years 2015–2024; document types article, conference paper, book chapter; language English
- **Export:** CSV, *all available information* (citation, bibliographical, abstract & keywords, funding, references)

### Concepts (keyword matrix)

| Financial context | AI technology | Human–AI relation |
|---|---|---|
| financial market*, stock*, investor*, portfolio*, robo-advis*, financial advi*, analyst* | "artificial intelligence", "machine learning", algorithm*, "large language model*" | "algorithm aversion", "algorithm appreciation", trust, "advice taking", "human-AI collaboration", "human-in-the-loop", over-reliance |

Synonyms inside a column are combined with `OR`, the three columns with `AND`, and false
matches are excluded with `AND NOT` (blockchain, "smart contract*", "Reliance Industries").

### Final query

> **TODO before publishing:** paste here the exact final query string, copied from your
> Scopus *Search history* (the 4th iteration, 256 results). The structure is:

```
TITLE-ABS-KEY ( <financial context terms joined by OR> )
AND TITLE-ABS-KEY ( <AI technology terms joined by OR> )
AND TITLE-ABS-KEY ( <human–AI relation terms joined by OR> )
AND NOT TITLE-ABS-KEY ( blockchain OR "smart contract*" OR "Reliance Industries" )
AND PUBYEAR > 2014 AND PUBYEAR < 2025
AND ( LIMIT-TO ( DOCTYPE , "ar" ) OR LIMIT-TO ( DOCTYPE , "cp" ) OR LIMIT-TO ( DOCTYPE , "ch" ) )
AND ( LIMIT-TO ( LANGUAGE , "English" ) )
```

## Screening

- Records retrieved by the final query: **256**
- Duplicates removed: **2**
- Excluded after title and author-keyword screening (not a financial context): **90**
- Included in the analysis: **164**

The list of the 164 included records (EID or DOI) is in `included_ids.csv`
(export it from Scopus or from `results/M.rds`; ids are not protected data).

## Reference values (to check your export)

| Indicator | Value |
|---|---|
| Documents | 164 |
| Sources | 149 |
| Authors | 463 |
| Annual growth rate | 37% |
| Average citations per document | 19.22 |
| References | 7,020 |
| Author keywords | 610 |
| International co-authorship | 20.73% |

Small differences can appear if Scopus has updated citation counts since the search date.
