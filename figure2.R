# Figure 2: mean ICPS score (4 raters) vs reported presence (normalized 1-7)
# Usage: Rscript figure2.R   (same folder as the CSV files; base R only) -> figure2.pdf
R <- read.csv("rater_means_as_submitted.csv", row.names = "study")
P <- read.csv("presence_extraction.csv", row.names = "study")
D <- data.frame(study = rownames(R), icps = rowMeans(R))
D$presence <- suppressWarnings(as.numeric(P[D$study, "normalized_1_7"]))
D$incl <- P[D$study, "included_in_correlation"]
D <- D[!is.na(D$incl) & startsWith(D$incl, "yes"), ]
D$type <- ifelse(D$study %in% c("VE06", "VE15"), "median",
          ifelse(D$study == "VE14", "adapted", "mean"))
pch <- c(mean = 16, median = 15, adapted = 17)
col <- c(mean = "#1f3f99", median = "#d9730d", adapted = "#b22222")
r <- cor.test(D$icps, D$presence)

pdf("figure2.pdf", width = 3.4, height = 2.6, pointsize = 8)
par(mar = c(3.2, 3.4, 0.6, 0.6), mgp = c(2, 0.6, 0))
plot(D$icps, D$presence, xlim = c(4, 6.5), ylim = c(4, 6.5), type = "n", las = 1, xaxs = "i", yaxs = "i",
     xlab = "Mean ICPS score (four raters)", ylab = "Reported presence (normalized 1-7)")
grid(col = "grey88", lty = 1)
abline(0, 1, lty = 2, col = "grey45")
points(D$icps, D$presence, pch = pch[D$type], col = col[D$type], cex = 1.1)
pos <- setNames(rep(4, nrow(D)), D$study); pos[c("VE15", "VE14", "VE06")] <- 3; pos[c("VE04")] <- 2; pos[c("VE12", "VE13")] <- 1
text(D$icps, D$presence, D$study, pos = pos[D$study], cex = 0.6, offset = 0.35)
legend("bottomright", bty = "o", box.col = "grey70", cex = 0.75,
       legend = c("Identity (y = x)", "Mean score", "Median score", "Adapted questionnaire"),
       lty = c(2, NA, NA, NA), col = c("grey45", col), pch = c(NA, pch))
dev.off()
cat(sprintf("n = %d, r = %.2f [%.2f, %.2f]\n", nrow(D), r$estimate, r$conf.int[1], r$conf.int[2]))
