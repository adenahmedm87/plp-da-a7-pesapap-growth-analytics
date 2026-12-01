# PesaPap growth memo
ADEN AHMED MOHAMED — Cohort 1M DEVIS

## Result
Across 1,443 A users and 1,557 B users, conversion was 10.46% versus 13.81%. The absolute lift was 3.34 percentage points (32.0% relative). The two-sided Pearson chi-square test gave p=0.00517; the 95% CI for the absolute lift is [1.01, 5.67] points. The 50:50 allocation check gave p=0.037.

## Impact
The point estimate implies 334 additional conversions per 10,000 comparable onboarding users, with an interval of 101–567. This is a conversion scenario, not a revenue forecast. Valid payments total KES 10,956,778 across 8,263 transactions and 2,716 active users. Fees, costs and contribution margin are absent, so incremental profit cannot be estimated. Champions account for 30.4% of valid payment value.

## Recommendation
Do not approve an unconditional rollout; gather more planned evidence. The nominal 50:50 sample-ratio check is below 0.05, so investigate assignment/exposure integrity before treating the lift as rollout-ready; this is a warning, not proof of broken randomisation. Confirm experiment exposure and conversion-window definitions before acting on real customers; monitor KYC completion, fraud, complaints, support burden and downstream activation. Prioritise a measured Champions retention pilot and an At risk win-back test with a holdout, using margin-based incentive limits. Obtain sign-off on metric definitions and investigate the signup chronology issue before operational deployment.

## Caveats
This seed-77 dataset is synthetic. 3,737 payments (31.1%) precede signup and are quarantined from behavioural analysis, not deleted or redated; experiment intention-to-treat counts remain unchanged. January and June are incomplete; June retention cells and future cells are flagged and excluded from comparable retention. First-observed-payment cohorts can be left-censored and signup cohorts have unequal follow-up. RFM quartiles and frequency tie-breaking are descriptive. SQL a–h are clearly assumed because their official wording was omitted from the supplied brief and lesson. No prespecified sample size, experiment duration or guardrail outcomes were provided.
