# AI Usage and Validation Notes

I used AI assistance while working on this project to speed up SQL query syntax, check Excel formula structure, and format markdown documentation. All numbers and findings were verified directly against the dataset in Excel and SQLite.

## Checks Performed
1. **Duplicate and Missing Value Counts:** Checked in Excel using Remove Duplicates on `complaint_id` (confirmed 25 duplicates removed, 4,975 remaining) and `COUNTBLANK` on `state` (confirmed 49 missing values labeled as `UNKNOWN`).
2. **Text Standardization:** Used `TRIM` and `PROPER`/sentence-case formulas in Excel to verify that `financial_product` mapped cleanly into 6 categories and `submission_channel` mapped into 4 channels.
3. **Closed-Case SLA Metrics:** Verified in both Excel (`COUNTIFS` / `AVERAGEIFS` where `response_status = "Closed"`) and SQLite (`WHERE response_status = 'Closed'`) that the timely response rate is 90.08% (4,202 / 4,665) and the average response time is 8.76 days.
4. **Company and Product Comparisons:** Cross-checked all pivot tables against SQL `GROUP BY` outputs to verify that Credit card is the top product (1,191 complaints), Unexpected fees is the top issue (545 complaints), and Atlas Consumer Finance (81.80%) and Cedar Finance (81.91%) have the lowest timely-response rates.
