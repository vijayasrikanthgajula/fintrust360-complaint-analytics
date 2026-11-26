# FinTrust 360 - Financial Customer Complaints & Response Analytics

This repository contains my data cleaning, SQL queries, Power BI dashboard setup, and operations report for the FinTrust 360 capstone project. The dataset includes 5,000 customer complaint records received between October 1, 2025 and October 15, 2026 across 8 financial companies.

## Folder Structure
- `data/raw_complaints.csv` - Original 5,000-row dataset provided for the project
- `data/FinTrust360_Cleaned_Workbook.xlsx` - Cleaned Excel file (4,975 unique records) with formula summary and cleaning log
- `sql/fintrust360_analysis.sql` - 10 SQL queries covering complaint volume, monthly trends, products, issues, companies, states, and response SLAs
- `dashboard/FinTrust360_Dashboard.png` - Screenshot of the Power BI report
- `dashboard/DAX_Measures_and_Setup.md` - DAX formulas used in Power BI
- `report/FinTrust360_Business_Analysis_Report.pdf` - Final report with key findings and recommendations
- `AI_USAGE.md` - Notes on how AI tools were used and how I verified the numbers

## Data Cleaning Steps
1. Removed 25 exact duplicate `complaint_id` rows (leaving 4,975 unique complaints).
2. Replaced 49 blank `state` fields with `UNKNOWN`.
3. Trimmed extra spaces and fixed inconsistent capitalization in `financial_product` (26 rows) and `submission_channel` (17 rows).
4. Checked `date_received`, `response_due_date` (15-day SLA window), and `date_company_responded`. Confirmed 0 negative response times.
5. Separated 310 `Open` complaints from 4,665 `Closed` complaints so open tickets are excluded from average response time and timely-response percentages.

## Summary Numbers
- Total Complaints: 4,975
- Open Complaints: 310 (6.23%)
- Closed Complaints: 4,665 (93.77%)
- Timely Response Rate (Closed): 90.08% (4,202 of 4,665 closed complaints)
- Average Response Time (Closed): 8.76 days
