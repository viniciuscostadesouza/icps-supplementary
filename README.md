# ICPS: Immersion and Coherence Potential Scale (supplementary material)

Data, scripts and the scoring tool for the paper. All analyses run in R (tested with R 4.3 and 4.5; package `psych`). Run every script from this folder.

```r
install.packages("psych")
source("analysis.R")         # Sections 4.2 and 4.3: ICC, correlations, Table 2 summary, test-retest
source("panel_agreement.R")  # Section 4.1: expert panel agreement
source("figure2.R")          # writes figure2.pdf
```

## Files

| File | Content |
|---|---|
| `ICPS_ApplicationGuide.pdf` | Application guide: scoring procedure and the complete rubric (23 factors, levels, scores and descriptions). |
| `ICPS_calculation_template.xlsx` | Scoring tool: select one anchored level per factor; the ICPS score appears when all 23 factors are rated. |
| `expert_panel_responses_anonymized.csv` | Expert panel answers (9 experts, 5-point Likert, 7 statements x 4 categories), anonymized (EXP1–EXP9, generic roles). |
| `internal_study.csv` | Section 4.2 / Table 2: five laboratory systems, SUS presence from the associated published papers (source table/section per row), ICPS at T1 and 20-day retest. |
| `rater_means_as_submitted.csv` | Section 4.3: per-study ICPS score submitted by each rater (DEV1–DEV4 = R1–R4 in the paper). Basis of all external analyses. |
| `presence_extraction.csv` | Section 4.3: reported presence per study (instrument, range, n, value, source location, normalization to 1–7, inclusion in the correlation). |
| `raters/` | Factor-level scores of R1–R3 as submitted, with notes on deviations (see `raters/README_raters.md`). |
| `analysis.R`, `analysis_output.txt` | Script and output for Sections 4.2–4.3. |
| `panel_agreement.R`, `panel_agreement_output.txt` | Script and output for Section 4.1. |
| `figure2.R`, `figure2.pdf` | Figure 2. |

## Change log with respect to the originally submitted material

The supplementary files of the original submission were replaced. The earlier external-validation table and expert-panel analysis did not correspond to the raw data and were withdrawn; all values in this package were recomputed from the raw data (rater submissions, panel form answers and the source articles).
