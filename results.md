# Results summary

Sample: 883 tech-company employees who are not self-employed.

## Contingency table (counts)

| Sought treatment | Knows: No | Knows: Not sure | Knows: Yes | Total |
|------------------|-----------|-----------------|------------|-------|
| No               | 220       | 137             | 90         | 447   |
| Yes              | 141       | 90              | 205        | 436   |
| Total            | 361       | 227             | 295        | 883   |

## Percentage who sought treatment

| Knows care options | Sought treatment (%) |
|--------------------|----------------------|
| No                 | 39.1                 |
| Not sure           | 39.6                 |
| Yes                | 69.5                 |

## Chi-square test (Visualisation.R)

X-squared = 71.724, df = 2, p-value = 2.663e-16

All expected counts are above 5 (smallest = 112.1), so the test is valid.
As p < 0.05, H0 is rejected: the proportion who sought treatment differs between the three groups.

## Additional checks (additional_analysis.R)

- Awareness of care options: No 40.9%, Not sure 25.7%, Yes 33.4%
- No vs Not sure (with Yates' correction): X-squared = 0.003108, df = 1, p-value = 0.9555 (no significant difference)
- Full dataset (n = 1,259): X-squared = 94.759, df = 2, p-value < 2.2e-16 (same pattern)
