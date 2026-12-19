# ICPS: inter-rater agreement and association with reported presence
# Usage: Rscript analysis.R   (run in the folder with the CSV files; requires package "psych")
# install.packages("psych")
library(psych)

R <- read.csv("rater_means_as_submitted.csv", row.names = "study")
P <- read.csv("presence_extraction.csv", row.names = "study")

# Agreement, 17 studies x 4 raters. Rows 2 and 5 of psych::ICC = ICC(2,1) and ICC(2,k): two-way random, absolute agreement
icc_all <- ICC(R, lmer = FALSE)
print(icc_all$results[c(2, 5), c("type", "ICC", "lower bound", "upper bound")])
cat("Rater means:\n"); print(round(colMeans(R), 2))
cat("Rater-rater Pearson r:\n"); print(round(cor(R), 2))
cat("Post hoc, without DEV2:\n")
print(ICC(R[, c("DEV1", "DEV3", "DEV4")], lmer = FALSE)$results[c(2, 5), c("type", "ICC")])

# Association with reported presence (studies with an extractable score)
D <- data.frame(ICPS_mean = rowMeans(R))
D$presence <- suppressWarnings(as.numeric(P[rownames(D), "normalized_1_7"]))
D$incl <- P[rownames(D), "included_in_correlation"]
D <- D[!is.na(D$incl) & startsWith(D$incl, "yes"), ]

report <- function(d, label) {
  pr <- cor.test(d$ICPS_mean, d$presence, method = "pearson")
  sp <- cor.test(d$ICPS_mean, d$presence, method = "spearman", exact = FALSE)
  cat(sprintf("%s: n = %d, r = %.2f [95%% CI %.2f, %.2f], p = %.2f; rho = %.2f, p = %.2f; mean |diff| = %.2f\n",
              label, nrow(d), pr$estimate, pr$conf.int[1], pr$conf.int[2], pr$p.value,
              sp$estimate, sp$p.value, mean(abs(d$ICPS_mean - d$presence))))
}
report(D, "Main")
report(D[rownames(D) != "VE14", ], "Sensitivity without VE14")

# Laboratory study (Table 3)
I <- read.csv("internal_study.csv")
cat(sprintf("Laboratory: N = %d, mean |diff| = %.2f\n", sum(I$n_exposed), mean(abs(I$ICPS_T1 - I$SUS_used))))
print(cor.test(I$ICPS_T1, I$SUS_used))
cat("Test-retest:\n"); print(cor.test(I$ICPS_T1, I$ICPS_T2_retest_20d))
print(ICC(I[, c("ICPS_T1", "ICPS_T2_retest_20d")], lmer = FALSE)$results[2, c("type", "ICC")])
