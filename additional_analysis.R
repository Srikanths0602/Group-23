# ============================================================
# additional_analysis.R
# Group 23 - ds349, survey.csv
# extra checks to support our main analysis in Visualisation.R
# ============================================================

library(tidyverse)

df <- read_csv("survey.csv")

# same filter as the main analysis
df_tech <- subset(df, self_employed == "No")
df_tech <- subset(df_tech, tech_company == "Yes")

# ---- 1. how many employees know their care options ----
care_counts <- table(df_tech$care_options)
print(care_counts)

care_counts_pct <- round(prop.table(care_counts) * 100, 1)
print(care_counts_pct)

# pie chart of the three groups, saved as png
png("care_options_groups_pie.png", width = 800, height = 650)
pie(care_counts,
    labels = paste(names(care_counts), "-", care_counts_pct, "%"),
    col = c("grey80", "lightblue", "steelblue"),
    main = "Do tech-company employees know their employer's\nmental health care options? (n = 883)",
    cex = 1.2,
    cex.main = 1.3)
dev.off()

# ---- 2. are the No and Not sure groups different? ----
care_table <- table(df_tech$treatment, df_tech$care_options)

# keep only the No and Not sure columns
no_notsure <- care_table[, c("No", "Not sure")]
print(no_notsure)
print(round(prop.table(no_notsure, margin = 2) * 100, 1))

# chi-square test on these two groups only
result_2 <- chisq.test(no_notsure)
print(result_2)

# ---- 3. does the result hold for the full dataset (no filter)? ----
full_table <- table(df$treatment, df$care_options)
print(full_table)
print(round(prop.table(full_table, margin = 2) * 100, 1))

result_3 <- chisq.test(full_table)
print(result_3)