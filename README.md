# PesaPap Growth Analytics

**ADEN AHMED MOHAMED — Cohort 1M DEVIS**

Analyse the supplied synthetic Kenyan digital-payments data using SQLite and Python: validate signup chronology, calculate precisely defined KPIs, segment users with RFM, assess first-transaction cohort retention and evaluate the simplified onboarding experiment.

## Required analysis and reproducibility files

- [Root .gitignore](.gitignore): excludes generated databases and CSVs.
- [Executed notebook](pesapap_analysis.ipynb): the KPI dictionary, RFM and retention tables appear directly after validation, before detailed SQL results.
- [Complete customer metrics tables](reports/customer_metrics.md): scorecard, full dictionary, RFM counts/value shares, retention matrix and cell-coverage flags.

## Headline recommendation

Hold unconditional rollout pending investigation of the 50:50 allocation warning (1,443 A versus 1,557 B; sample-ratio p=0.0374), then consider a staged rollout if assignment integrity and operational guardrails are confirmed. Conversion increases from **10.46% to 13.81%**, a **3.34 percentage-point** absolute lift (**31.96% relative**); two-sided Pearson chi-square **p=0.00517**, with a **95% absolute-lift interval of 1.01–5.67 points**. This implies about **334 extra conversions per 10,000 comparable users**, not a profit forecast. These are synthetic results, not evidence from a live PesaPap experiment.

## Tables, grain and keys

| Table/view | One row represents | Primary key | Foreign key / relationship |
|---|---|---|---|
| users | Registered account (3,000) | user_id | None |
| transactions | Raw payment (12,000) | txn_id | user_id → users.user_id (many-to-one) |
| experiment | Randomised assignment and conversion flag (3,000) | user_id | user_id → users.user_id (one-to-one) |
| valid_transactions | Raw payment on/after signup (8,263) | Inherited unique txn_id | Join transactions to users; no edits to raw records |

SQLite tables explicitly enforce primary keys, foreign keys, positive amounts and experiment categories. Dates are validated as ISO YYYY-MM-DD strings. The experiment column `group` is quoted in SQL because GROUP is a reserved keyword.

## How to run

Use Python 3.10+ from the repository root:

```bash
python -m pip install -r requirements.txt
python generate_data.py
```

Open `pesapap_analysis.ipynb` with Jupyter or Colab, restart the kernel, run all cells top to bottom, and save it. The notebook reruns the unchanged seed-77 generator, rebuilds `pesapap.db`, reads `sql/queries.sql`, executes validation and every a–h query using `pd.read_sql`, and regenerates `reports/growth_memo.md`. In Colab, clone the repository and change into its root before running. Jupyter/Colab is the notebook interface and is separate from the three analysis dependencies. SQLite, pathlib, runpy, re and calendar are Python standard-library modules.

All calculation outputs are committed in the notebook as readable text tables; there are no embedded chart payloads. The database and three generated CSVs are ignored by Git and must be generated locally.

## Validation and metric decisions

**3,737 payments (31.14%) involving 1,749 users precede signup**, totalling **KES 5,022,531**. Independently generated signup/payment dates cause this chronology issue. Keep raw transactions unchanged, investigate source chronology and quarantine pre-signup payments through the `valid_transactions` view. Do not shift signup dates or infer which field is wrong. Behavioural KPIs, RFM and retention use the 8,263 valid payments; experiment analysis retains all 3,000 assignments as intention-to-treat. The notebook displays the raw/invalid/valid counts and value reconciliation.

Payment amounts are **transaction value, not company revenue**. Mean transaction value is an AOV analogue; no order or fee data exists. Observed activation is the proportion of registered users with at least one valid payment within the extract, not experiment conversion or a fixed post-signup conversion rate. A metric dictionary defines every scorecard item and derived rate.

## Assumed SQL questions a–h

The supplied assignment and lesson describe SQL a–h but omit their exact wording. The user authorised proceeding with explicit assumptions. These questions are therefore proposed mappings, not a claim about omitted official instructions; revise them if the instructor supplies the exact questions.

| Query | Business question |
|---|---|
| validation | How many payments precede signup, affecting how many users and how much value? |
| a | What are valid count, value, active users and mean transaction value? |
| b | Which counties lead by valid payment value? |
| c | Which products lead by value, volume and value share? |
| d | How do acquisition channels compare on observed activation and value? |
| e | Which users have at least five valid payments, using HAVING? |
| f | Which registered users have no valid payment, using LEFT JOIN and IS NULL? |
| g | What is monthly growth, and which periods are incomplete? |
| h | What are county monthly growth, running value and direction? |

Both **g and h contain CTEs, CASE WHEN and LAG**. All questions are commented in `sql/queries.sql`; the notebook loads and executes that same file, rather than maintaining a different query copy.

## Customer and experiment methods

RFM follows lesson Section 5.8 on valid payments: snapshot one day after the latest payment; recency reversed quartiles; frequency ranked before quartiling (deterministic user_id order for ties); monetary quartiles; score bands 3–5 At risk, 6–8 Needs attention, 9–10 Loyal, 11–12 Champions. Users without valid payments remain separately unactivated. Segment counts and shares of payment value reconcile to the valid population.

Cohorts are based on first valid observed transaction month. Retention is distinct cohort users active in month age m divided by month-0 cohort users. January begins mid-month and June ends on 13 June; all June and future cells are labelled and masked from comparable retention. Counts and coverage flags are printed separately. Do not read partial-period drops as churn.

The experiment uses a two-sided chi-square test at α=0.05, a 50:50 sample-ratio check, county/channel balance tables, intention-to-treat conversion, absolute and relative lift, an unpooled normal 95% CI for the difference in proportions, and a Yates-corrected sensitivity. No cost, fees, experiment dates, preplanned sample size, downstream activation or fraud/KYC guardrails are available. Statistical significance is not proof of profitability or safe rollout.

## Deliverables

- `generate_data.py`: supplied seed-77 generator.
- `sql/queries.sql`: validation and assumed questions a–h.
- `pesapap_analysis.ipynb`: executed analysis, dictionary, RFM, retention and experiment.
- `reports/growth_memo.md`: Result, Impact, Recommendation and Caveats.
- `.gitignore`: generated CSVs and databases excluded.
- `requirements.txt`: pandas, numpy, scipy.
