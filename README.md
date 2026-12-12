# Group-23

Team Research and Development Project (7COM1079), University of Hertfordshire

## Dataset
ds349 – Mental Health in Tech Survey (survey.csv), published by Open Sourcing Mental Illness on Kaggle (2014 survey).
- 1,259 responses and 27 columns (each row is one respondent)
- Filtered in R to 883 tech-company employees who are not self-employed
- Source: https://www.kaggle.com/datasets/osmi/mental-health-in-tech-survey

## Research question
Is there a difference in the proportion of tech-company employees who have sought mental health treatment, depending on whether they know their employer's mental health care options (Yes, No or Not sure)?

- Dependent variable: treatment (Yes/No)
- Independent variable: care_options (Yes/No/Not sure)
- Test: Pearson chi-square test of independence

The research question was changed after our presentation on 19/11/2026, as the original question (family_history vs treatment) was considered too basic.

## Requirements
R with the tidyverse package – install it with install.packages("tidyverse")

## How to run
1. Open Group-23.Rproj in RStudio
2. Install tidyverse if needed: install.packages("tidyverse")
3. Open Visualisation.R and click Source
4. The chart is saved as care_options_treatment.png and the results are printed in the Console
5. Optional: open additional_analysis.R and click Source for the supporting checks

## Files
- Visualisation.R – main analysis: filtering, contingency table, stacked bar chart and chi-square test
- additional_analysis.R – supporting checks: care options group sizes (pie chart), No vs Not sure test and full-dataset test
- care_options_treatment.png – main chart (normalised stacked bar chart)
- care_options_groups_pie.png – pie chart of care options awareness
- results.md – summary of the contingency table, percentages and chi-square results
- data_check.R – initial checks for our original RQ (family_history vs treatment), later replaced
- backup_employer_support.R – exploration of backup RQs (care options, benefits vs treatment)
- backup_workplace_culture.R – exploration of workplace culture variables as backup RQs
- rejected_options.R – research questions we tested and rejected
- survey.csv – dataset ds349

## Team members
- Suchita Akkalaneni Venkat
- Dayanidhi Meganathan
- Naga Srikanth Surneddi
- Vasantha Rani Vanaparthi
- Madhu Sai Pothuraju
