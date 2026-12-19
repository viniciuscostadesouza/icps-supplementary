# Expert panel agreement (Agree + Strongly agree) per category and statement (Section 4.1).
d <- read.csv("expert_panel_responses_anonymized.csv", stringsAsFactors = FALSE)
n <- nrow(d); agree <- c("Agree", "Strongly agree")
cats <- c("Engagement", "Personal_Characteristics", "Interaction_Fidelity", "Display_Fidelity")
qs <- c("Q1_contribute", "Q2_belong", "Q3_factor_desc", "Q4_score_values",
        "Q5_level_variation", "Q6_level_desc", "Q7_complete")
cat(sprintf("n = %d experts\n", n))
tab <- sapply(cats, function(c) sapply(qs, function(q) {
  k <- sum(d[[paste0(c, "_", q)]] %in% agree); sprintf("%d/%d (%.1f%%)", k, n, 100 * k / n)
}))
print(noquote(tab))
for (k in c("knowledge_VR_0_10", "knowledge_presence_0_10"))
  cat(sprintf("%s: M = %.1f, range %d-%d\n", k, mean(d[[k]]), min(d[[k]]), max(d[[k]])))
print(table(d$role))
