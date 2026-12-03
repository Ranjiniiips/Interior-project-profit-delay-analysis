# Interior Project Profit & Delay Analysis

Analyzed 20 interior projects to find why profit drops and why projects get delayed.

## Tools Used
- SQL (MySQL Workbench)
- Python (Pandas)
- Power BI
- Excel / CSV

## Key Findings
- Average Profit: 16.52%
- Average Delay: 7.55 Days
- Kitchen projects have lowest profit (~11%)
- Projects with 3+ revisions have lower profit and higher delay
- 0 revisions = ~2 days delay, 5 revisions = ~20 days delay

## Files
- `analysis.sql` - SQL queries for profit and delay
- `analysis.py` - Python analysis with Pandas
- `data.csv` - 20 projects dataset
- `dashboard.png` - Power BI dashboard screenshot

## Dashboard
![Dashboard](Screenshot 2026-12-03 131447.png)

## Business Recommendation
- Limit free revisions to 2 per project
- Charge extra after 2 revisions
- Give special pricing / cost control for Kitchen projects
