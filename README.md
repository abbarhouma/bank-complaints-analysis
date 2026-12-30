# Bank Complaint Analysis (2021–2026)

An end-to-end analysis of **1.16 million U.S. consumer complaints** about banks and financial apps, using public data from the Consumer Financial Protection Bureau (CFPB). I loaded the raw data into SQL Server, cleaned it with SQL, analyzed it with SQL queries, and built a Power BI dashboard on top.

![Dashboard](dashboard.png)

## Tools
- **SQL Server 2025 Express** and **SSMS**: loading, cleaning and analysis (T-SQL)
- **Power BI Desktop**: dashboard, DAX measures
- **Data source:** [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/)

## Data
- Complaints received **January 2021 to December 2026**, for five banking products: credit cards, checking and savings accounts, money transfers, mortgages, and vehicle loans.
- The CFPB site only exports 100,000 complaints at a time, so I downloaded the data in **20+ chunks** by date range.
- The raw files are not in this repo because of their size. They can be downloaded from the link above.

## Process
1. **Load:** wrote a T-SQL script that loops through every CSV in a folder and bulk loads them into one staging table (1,169,987 rows).
2. **Clean:**
   - Removed **2,121 duplicate complaints** caused by overlapping downloads, using `ROW_NUMBER()` over the complaint ID.
   - Converted text dates (e.g. `2021-01-01T00:25:06.000Z`) to real dates, and replaced the placeholder `None` with proper NULLs.
3. **Data quality fix:** found that credit card complaints seemed to start in 2023. The CFPB had renamed the product in 2023, so older complaints were filed under "Credit card or prepaid card". I downloaded them, relabeled **96,779** credit card complaints, and removed **10,232** prepaid card complaints so every year is consistent. Final table: **1,157,634 complaints**.
4. **Analyze:** SQL queries for complaint volume by company, product, issue and month, late response rates, and money-back (monetary relief) rates.
5. **Visualize:** Power BI dashboard with DAX measures, year and company slicers, and a monthly trend line.

## Key Findings
- **Complaints nearly tripled**, from about 105,000 in 2021 to about 294,000 in 2026.
- **January 2025 had 81,307 complaints**, about five times a normal month. Most came from money transfer apps: roughly 30,000 against Block (Cash App) and about 16,500 against Early Warning Services (Zelle). The spike lined up with CFPB actions against Zelle's operator (December 2024) and Block (January 2025).
- **Credit cards are the most complained-about product**, and they grew every year, from 27,656 complaints in 2021 to 100,504 in 2026.
- **The most common issue is managing a checking or savings account** (198,873 complaints), followed by problems with a purchase on a credit card statement (99,671).
- **JPMorgan Chase, Wells Fargo and Capital One** receive the most complaints. Bigger banks have more customers, so a higher count does not mean worse service.
- **Only 1.19% of complaints got a late response.** The highest late rates were at smaller fintechs and lenders, such as Current and Robinhood, not the big banks.
- **Who gives money back:** Bread Financial (35.4%), Bank of America (30.5%) and Citibank (25.6%) close the most complaints with monetary relief. TD Bank US was at 19.5%.

## Limitations
- These are only complaints people escalated to the CFPB. Most complaints go straight to the bank and are not included.
- More complaints does not necessarily mean worse service. It can also reflect more customers or more awareness of the CFPB.
- December 2026 is a partial month, and recent complaints are published with a delay.

## Repository Contents
- `sql/` – numbered SQL scripts, in the order they were run
- `BankComplaintsDash.pbix` – Power BI dashboard
- `dashboard.png` – dashboard screenshot
