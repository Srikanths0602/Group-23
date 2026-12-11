# ============================================================
# data_check.R
# Purpose: initial data checks for our ORIGINAL research question
# NOTE: This RQ was replaced after the 19/11/2026 presentation as too
#       basic. The final analysis is in Visualisation.R.
#
# Original RQ: Is there a difference in the proportion of survey
#              respondents who have sought mental health treatment
#              between those with and without a family history of
#              mental illness?
# Independent variable: family_history (nominal: Yes/No)
# Dependent variable:   treatment      (nominal: Yes/No)
# ============================================================

library(tidyverse)

# Load the dataset
df <- read_csv("survey.csv")

# ---- Dataset overview ----
# Number of survey responses (rows)
print(nrow(df))

# All 27 column names
print(colnames(df))

# Year each response was submitted
# (first 4 characters of Timestamp, as in Practical 2)
df$year <- substr(as.character(df$Timestamp), 1, 4)
print(table(df$year))

# ---- Original research question: family_history vs treatment ----
# Check both variables only contain Yes/No
print(unique(df$family_history))
print(unique(df$treatment))

# Group sizes (to check both groups are large enough)
print(table(df$family_history))

# Counts: family_history down the side, treatment across the top
print(table(df$family_history, df$treatment))

# Row percentages: % who sought treatment in each family_history group
print(round(prop.table(table(df$family_history, df$treatment), margin = 1) * 100, 1))
