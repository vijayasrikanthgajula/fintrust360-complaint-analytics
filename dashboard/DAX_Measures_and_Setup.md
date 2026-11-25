# Power BI Setup & DAX Measures Guide (`FinTrust360.pbix`)

## 1. Data Model
- **Primary Fact Table:** `Cleaned_Complaints` (imported from `FinTrust360_Cleaned_Workbook.xlsx`, 4,975 rows)
- **Date Table:** Standard Calendar table linked to `Cleaned_Complaints[date_received]`

## 2. Core DAX Measures (Open Complaints Excluded from SLA Metrics)
```dax
Total Complaints = COUNTROWS(Cleaned_Complaints)

Open Complaints =
CALCULATE(
    COUNTROWS(Cleaned_Complaints),
    Cleaned_Complaints[response_status] = "Open"
)

Closed Complaints =
CALCULATE(
    COUNTROWS(Cleaned_Complaints),
    Cleaned_Complaints[response_status] = "Closed"
)

Timely Closed Complaints =
CALCULATE(
    COUNTROWS(Cleaned_Complaints),
    Cleaned_Complaints[response_status] = "Closed",
    Cleaned_Complaints[timely_response] = "Yes"
)

Timely Response Rate =
DIVIDE([Timely Closed Complaints], [Closed Complaints], 0)

Average Response Time =
CALCULATE(
    AVERAGE(Cleaned_Complaints[response_days]),
    Cleaned_Complaints[response_status] = "Closed"
)
```
