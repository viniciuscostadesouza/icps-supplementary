# Rater data (external evaluation, Section 4.3)

Four raters (R1–R4) applied the 23-factor ICPS rubric to 17 published VR studies (VE01–VE17, as in Table 4). Files are anonymized copies of what each rater submitted: rater names, file names and spreadsheet metadata were removed; values were not changed.

Factor codes follow Table 2: E1–E7 (Engagement), IF1–IF2 (Interactive Fidelity), SF1–SF14 (Sensorial Fidelity).

## Files

| File | Content |
|---|---|
| `../rater_means_as_submitted.csv` | Per-study ICPS score submitted by each rater. **Basis of all analyses** (ICC, correlation). |
| `R1_factor_scores.csv` | R1 factor scores, one row per study, from R1's factor sheet. Columns F01–F23 are in the order of R1's sheet. |
| `R1_summary_as_submitted.csv` | R1's summary sheet: submitted ICPS score per study, plus the presence instrument and value R1 noted from each article (verbatim). |
| `R2_factor_scores.csv`, `R2_selected_levels.csv` | R2 scores and the anchored level selected for each factor, from R2's per-study forms. |
| `R3_factor_scores.csv`, `R3_selected_levels.csv` | Same for R3. |

R4 submitted only per-study scores (in `../rater_means_as_submitted.csv`), as reported in a results table of R4's own written report; no factor-level forms exist. For two studies with two experiments (VE05, VE13), R4's score is the mean of the two experiments.

## Deviations and notes (recorded, not corrected)

1. **R1 scores between anchor levels.** Many of R1's factor scores are values between the predefined anchor levels (e.g., 4.5, 6.4). They are kept as submitted.
2. **R1 summary vs factor sheet.** For VE01 the mean of R1's 23 factor scores is 4.41, while the submitted score is 4.36. Several other submitted scores are truncated rather than rounded (differences of 0.01). Analyses use the submitted scores.
3. **R2 and R3** selected anchored levels in the spreadsheet form; every value matches the level selected. Their mean factor scores equal the submitted per-study scores.
4. **R3 file numbering.** An earlier delivery of R3's forms had the files for VE01 and VE14 swapped by number; files here are assigned by article title.
5. Raters read the full articles and were not blinded to reported presence; no calibration session was held.
