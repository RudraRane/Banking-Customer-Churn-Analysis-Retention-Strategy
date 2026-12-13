# Banking Customer Churn Analysis

A portfolio project analysing customer attrition for a three-market retail bank using **PostgreSQL, Excel and predictive-model evaluation results**. The aim is to identify where churn is concentrated, quantify balances held by customers who churned, and translate the findings into practical retention priorities.

**Author:** Rudra Rane  
**Dataset:** 10,000 customer records across France, Germany and Spain  
**Outcome:** `exited` (`1` = churned, `0` = retained)

## Business problem

A retail bank wants to understand which customers are leaving, where churn is concentrated, what characteristics are associated with attrition, and which retention actions should be investigated first. The analysis considers both customer counts and balances associated with churn.

## Headline findings

- **20.37% overall churn:** 2,037 of 10,000 customers churned.
- **Germany has the highest churn:** approximately 32.44%, compared with 16.15% in France and 16.67% in Spain.
- **Churn varies by age:** customers aged 50–59 have the highest observed churn rate, at approximately 56%.
- **Engagement is associated with retention:** inactive members churn at approximately 26.85%, compared with 14.27% for active members.
- **Product count has a non-linear relationship:** one-product customers churn at approximately 27.7%, compared with 7.6% for two-product customers. Three- and four-product groups have very high observed rates but are much smaller.
- **Balances associated with churn are material:** churned customers held approximately €185.6m in balances in this sample. The source does not specify currency; euro figures are a presentation assumption.
- **Credit score, tenure, estimated salary and credit-card ownership** show limited separation in this dataset.

These are descriptive associations. They do not establish why customers leave or prove that an intervention will reduce churn.

## Recommended business actions

1. Pilot reactivation outreach for retained, inactive customers aged 40+ with positive balances. The case study identifies 587 customers in this target group, holding approximately €70.4m.
2. Investigate the German proposition through pricing, fees, service, digital-journey benchmarking and exit research.
3. Test a second-product proposition for suitable one-product customers; review complaints, fees and sales practices for customers with three or more products.
4. Research life-stage needs among customers aged 50+, particularly inactive customers.
5. Investigate the gender churn gap through customer research before designing targeted offers.
6. Prioritise retention by value as well as volume, and evaluate campaigns using a control group.

## Repository structure

```text
banking-customer-churn/
├── README.md
├── data/
│   ├── README.md
│   └── churn_modelling_anonymised.csv
├── dashboard/
│   ├── README.md
│   └── bank_customer_churn_dashboard_anonymised.xlsx
├── reports/
│   ├── README.md
│   └── customer_churn_case_study.pdf
└── sql/
    ├── README.md
    ├── 00_create_customers_table.sql
    ├── 01_data_validation.sql
    └── Q01–Q14 analysis scripts
```

## How to run

### Requirements
- PostgreSQL
- DBeaver or another PostgreSQL client
- Microsoft Excel or a compatible spreadsheet application

### 1. Create the table
Create a PostgreSQL database, connect to it in DBeaver, open `sql/00_create_customers_table.sql` and execute it.

### 2. Import the CSV
Right-click the `customers` table → **Import Data** → select `data/churn_modelling_anonymised.csv`. Confirm the header row, comma delimiter and UTF-8 encoding, and map columns by name.

The CSV uses snake_case headers matching the PostgreSQL table. It retains the 14 analytical fields but replaces original customer IDs and surnames with sequential IDs and pseudonymous labels.

### 3. Validate and analyse
Run `sql/01_data_validation.sql`, then run the Q01–Q14 scripts. Each query file begins with the business question it answers. See `sql/README.md` for the index.

### 4. Review the dashboard and report
Open `dashboard/bank_customer_churn_dashboard_anonymised.xlsx` and read `reports/customer_churn_case_study.pdf`.

## Predictive-model results reported in the workbook

| Model | Test AUC |
|---|---:|
| Logistic regression | 0.8468 |
| Random forest | 0.8734 |
| Gradient boosting | 0.8783 |

The workbook reports gradient-boosting precision of **62.8%** and recall of **66.8%** at a 0.3 threshold. The top 20% of scored customers capture approximately **64.2% of churners** in the reported test-set gain table.

The repository contains these reported evaluation results, but not the model-training code or a deployable model artifact. They are not independently reproducible from this repository alone. Q13 is a separate rule-based heuristic, not the gradient-boosting model.

## Data privacy, assumptions and limitations

- The public CSV and dashboard copy pseudonymise customer IDs and surnames. The customer-level `At_Risk_Customers` worksheet has been removed from the public dashboard copy.
- Check the source dataset's licence and redistribution terms before publishing the CSV. If redistribution is not permitted, remove it and explain how to obtain the original dataset.
- The workbook retains its `Data` sheet because the dashboard and supporting analysis depend on it.
- The source does not specify currency. Euro-denominated figures are presentation assumptions.
- The financial case uses assumptions for margin, campaign cost and save rate; replace these with bank-specific figures before operational use.
- This is a single-snapshot dataset without event dates, complaints, contact history, competitor pricing or reasons for leaving. It identifies patterns, not root causes.
- Small segments, especially customers with three or four products, should be treated as investigation signals.
- Do not use the example priority segment as a real customer contact list.

## Skills demonstrated

PostgreSQL table design and validation; SQL aggregation and segmentation; Excel dashboards and KPI reporting; interpretation of AUC, precision, recall and gain/lift; business recommendations; communication of assumptions and limitations.

---

*Independent portfolio case study based on a 10,000-record sample dataset. It does not represent the performance or practices of a real bank.*
