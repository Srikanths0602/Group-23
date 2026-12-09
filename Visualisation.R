# ============================================================
# Visualisation.R
# Group 23 - ds349, survey.csv (Mental Health in Tech Survey)
#
# RQ: Is there a difference in the proportion of tech-company employees who
#     have sought mental health treatment, depending on whether they know
#     their employer's mental health care options (Yes, No or Not sure)?
#
# DV: treatment    (Yes/No)          - nominal
# IV: care_options (Yes/No/Not sure) - nominal
#
# H0: no difference in the proportion who sought treatment between the
#     three care_options groups (Yes, No, Not sure)
# H1: there is a difference in the proportion who sought treatment between
#     the three care_options groups
# ============================================================

library(tidyverse)

# read the dataset
df <- read_csv("survey.csv")

# ---- how many rows in the full dataset ----
print(nrow(df))   # should be 1259

# ---- filter the data in R (not in Excel) ----
# remove self-employed people
df_tech <- subset(df, self_employed == "No")

# keep only people whose employer is a tech company
df_tech <- subset(df_tech, tech_company == "Yes")

print(nrow(df_tech))   # should be 883

# ---- first 5 rows of the columns we use ----
print(head(df_tech[, c("self_employed", "tech_company", "care_options", "treatment")], 5))

# ---- contingency table ----
# treatment (DV) in rows, care_options (IV) in columns
care_table <- table(df_tech$treatment, df_tech$care_options)
print(care_table)

# how many people in each care_options group
print(table(df_tech$care_options))

# how many did / did not seek treatment
print(table(df_tech$treatment))

# ---- percentages per care_options group ----
# margin = 2 -> each column adds up to 100%
care_pct <- prop.table(care_table, margin = 2) * 100
print(round(care_pct, 1))

# ---- stacked bar chart (each bar = 100%), saved as png ----
cols <- c("grey80", "steelblue")

png("care_options_treatment.png", width = 900, height = 650)

barplot(care_pct,
        col = cols,
        names.arg = c("No", "Not sure", "Yes"),
        main = "Sought mental health treatment by knowledge of care options\n(tech-company employees, n = 883)",
        xlab = "Knows employer's mental health care options",
        ylab = "Percentage of employees (%)",
        ylim = c(0, 130),   # extra space at the top for the legend
        cex.names = 1.3,    # bigger text so it is readable in the report
        cex.axis = 1.2,
        cex.lab = 1.3,
        cex.main = 1.3)

legend("topright",
       legend = c("Did not seek treatment", "Sought treatment"),
       fill = cols,
       bty = "o",
       bg = "white",
       box.col = "black",
       cex = 1.2)

dev.off()

# ---- chi-square test ----
# checks if treatment and care_options are independent (H0)
result <- chisq.test(care_table)
print(result)

# check expected counts are all above 5 so chi-square is ok
print(round(result$expected, 1))