# PesaPap customer metrics

Calculated from valid on/after-signup payments; raw records retained.

## KPI scorecard

| metric | value | unit |
| --- | --- | --- |
| Registered users | 3000.0 | users |
| Valid transactions | 8263.0 | transactions |
| Payment value | 10956778.0 | KES |
| Mean transaction value (AOV analogue) | 1326.005 | KES/transaction |
| Observed active users | 2716.0 | users |
| Observed activation | 90.533 | % registered |
| Transactions per active user | 3.042 | transactions/user |
| Last 30 days active users | 1691.0 | users |

## Complete metric dictionary

| name | definition | calculation |
| --- | --- | --- |
| Registered users | Unique accounts in users | COUNT(DISTINCT users.user_id) |
| Valid transactions | Payments on/after signup in the extract | COUNT(*) FROM valid_transactions |
| Payment value | Sum of valid payment amounts; excludes no unknown refunds or fees | SUM(amount) FROM valid_transactions |
| Mean transaction value (AOV analogue) | Valid value divided by valid transaction count | SUM(amount)/COUNT(*) |
| Observed active users | Accounts with at least one valid payment in extract | COUNT(DISTINCT user_id) FROM valid_transactions |
| Observed activation | Observed active users / all registered users | 100*active_users/registered_users |
| Transactions per active user | Valid count / observed active users | COUNT(*)/COUNT(DISTINCT user_id) |
| Last 30 days active users | Distinct transactors from 2026-05-15 through 2026-06-13, inclusive | COUNT(DISTINCT user_id) in trailing 30 calendar days |
| Monthly growth | Change in value relative to prior calendar month; compare complete periods | 100*(value-LAG(value))/NULLIF(LAG(value),0) |
| Product value share | Product valid value / all valid value | 100*SUM(product amount)/SUM(all amount) |
| Cohort retention | First-valid-payment cohort users transacting at age m / cohort users | 100*COUNT(DISTINCT active user_id)/month_0_users |
| Experiment conversion | Assigned users with converted=1 / all users assigned to that group | 100*SUM(converted)/COUNT(*) by group |

## RFM segments

| segment | users | payment_value_kes | mean_value_kes | user_share_pct | value_share_pct |
| --- | --- | --- | --- | --- | --- |
| At risk | 674 | 845119.0 | 1253.89 | 24.82 | 7.71 |
| Needs attention | 991 | 3087541.0 | 3115.58 | 36.49 | 28.18 |
| Loyal | 641 | 3697918.0 | 5768.98 | 23.6 | 33.75 |
| Champions | 410 | 3326200.0 | 8112.68 | 15.1 | 30.36 |

Unactivated registered users: 284. Snapshot: 2026-06-14. Frequency ties use deterministic user_id order.

## Cohort retention (%)

| cohort | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026-01 | 100.0 | 52.4 | 56.0 | 51.8 | 58.1 | Incomplete/future |
| 2026-02 | 100.0 | 57.5 | 56.6 | 54.3 | Incomplete/future | Incomplete/future |
| 2026-03 | 100.0 | 57.5 | 57.8 | Incomplete/future | Incomplete/future | Incomplete/future |
| 2026-04 | 100.0 | 56.9 | Incomplete/future | Incomplete/future | Incomplete/future | Incomplete/future |
| 2026-05 | 100.0 | Incomplete/future | Incomplete/future | Incomplete/future | Incomplete/future | Incomplete/future |
| 2026-06 | Incomplete/future | Incomplete/future | Incomplete/future | Incomplete/future | Incomplete/future | Incomplete/future |

## Cell coverage flags

| cohort | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026-01 | Complete | Complete | Complete | Complete | Complete | Partial month |
| 2026-02 | Complete | Complete | Complete | Complete | Partial month | Not yet observable |
| 2026-03 | Complete | Complete | Complete | Partial month | Not yet observable | Not yet observable |
| 2026-04 | Complete | Complete | Partial month | Not yet observable | Not yet observable | Not yet observable |
| 2026-05 | Complete | Partial month | Not yet observable | Not yet observable | Not yet observable | Not yet observable |
| 2026-06 | Partial month | Not yet observable | Not yet observable | Not yet observable | Not yet observable | Not yet observable |

## Cohort sizes

| cohort | cohort_users |
| --- | --- |
| 2026-01 | 191 |
| 2026-02 | 525 |
| 2026-03 | 651 |
| 2026-04 | 750 |
| 2026-05 | 491 |
| 2026-06 | 108 |

Cohort = first valid observed transaction month. Incomplete June cells and future cells are masked, not zero. January starts mid-month, so its cohort is left-censored. This is non-consecutive monthly retention, not survival or proof of loyalty.
