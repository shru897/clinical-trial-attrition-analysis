# Findings Memo: Clinical Trial Attrition Analysis (Week 3)

**Author:** Shruthi T  |  **Date:** 17-12-2026

## 1. Question
Are the patterns seen in the SQL analysis statistically meaningful? This memo checks (a) how long trials last and (b) whether participant dropout differs between Phase 2 and Phase 3 trials.

## 2. Data and method
- Data: 10,278 Phase 2/Phase 3 interventional trials (start date 2010 onwards) from ClinicalTrials.gov, cleaned in Python and stored in SQLite.
- Duration analysis: descriptive statistics (Excel Analysis ToolPak) on 10,180 trials. 98 trials with imputed or missing duration were excluded.
- Dropout test: two-sample t-test on dropout rate, Phase 2 (n = 1,686) vs Phase 3 (n = 1,115), using trials with posted participant flow. H0: mean dropout is equal; H1: it differs; alpha = 0.05.
- An F-test was run first to choose between equal-variance and Welch t-tests. Both t-tests were run as a check.

## 3. Results
**Trial duration**
- Mean 1,198 days (about 3.3 years); median 957 days; standard deviation 951 days.
- Skewness 1.70 and kurtosis 4.10: the distribution is strongly right-skewed (a few very long trials) and not normal. By phase, the shape is the same; Phase 2/3 combined trials are the shortest (median 851 days).

**Dropout, Phase 2 vs Phase 3**
- Mean dropout: Phase 2 = 27.0%, Phase 3 = 27.9%.
- F-test: F = 1.077, two-tailed p = 0.179, so variances are not significantly different.
- Equal-variance t-test: t = -0.680, df = 2,799, p = 0.497.
- Welch t-test: t = -0.685, df = 2,445, p = 0.494.
- Decision: fail to reject H0. There is no statistically significant difference in dropout between the two phases.

## 4. What it means for the business
- Phase alone does not explain attrition. Planning teams should not assume Phase 3 trials lose more participants than Phase 2 trials.
- The SQL ranking showed that dropout varies much more by therapeutic area: Oncology had the highest average dropout (42.4%), followed by Neurology (30.9%) and Immunology/Dermatology (27.4%). Retention planning is better targeted by therapeutic area than by phase.
- Duration is skewed, so planners should use the median (about 2.6 years) rather than the mean when estimating how long a trial will run.

## 5. Limitations
- Dropout rates exist only for trials that posted results (2,801 trials), which may not represent all trials.
- "Not significant" does not prove the phases are equal; it only means this data cannot show a difference.
- Dropout rates are proportions bounded between 0 and 1 and are not perfectly normal; the large samples make the t-test reasonably robust, but a non-parametric test could be added.
- Therapeutic areas were assigned with a keyword dictionary (90.4% trial-level coverage), and stop reasons have a large "Other" category (about 25%).
- Some trials have a duration of 0 days, which may be a data quirk.
- These are associations in registry data, not proof of cause.