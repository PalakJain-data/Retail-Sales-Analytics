# Retail Sales Revenue & Profitability Optimization (SQL + Excel)

## Project Overview
Analyzed the Sample Superstore retail dataset (2014–2017) to identify revenue drivers, regional performance differences, product profitability, and potential profit leakage associated with discounting.

## Business Questions
- Which regions and products contribute the most revenue and profit?
- How does profitability vary across product categories and sub-categories?
- How are different discount levels associated with profit performance?
- Which areas may need pricing, discount, or product-mix review?

## Tools & Skills

- **MySQL:** Data analysis using SELECT, aggregate functions, GROUP BY, CASE WHEN, date conversion, RANK() window functions, HAVING, ORDER BY, and LIMIT.
- **Microsoft Excel:** Data review, PivotTables, PivotCharts, KPI cards, business insights, and executive dashboard creation.

## Excel Dashboard KPIs — Complete Dataset (9,994 Records)

| KPI | Value |
|---|---:|
| Total Sales | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Total Records | 9,994 |
| Average Sales per Record | $229.86 |
| Average Profit per Record | $28.66 |

## Key SQL Findings — 9,694 Records Analyzed

### Discount Performance

| Discount Group | Profit |
|---|---:|
| No Discount | $317,184.04 |
| Low Discount | $99,827.47 |
| High Discount | -$134,153.76 |

High-discount transactions were associated with an aggregate loss. This is an observed relationship, not proof that discounts alone caused the losses.

### Category Profitability

| Category | Profit Margin |
|---|---:|
| Technology | 17.39% |
| Office Supplies | 17.13% |
| Furniture | 2.32% |

### Product and Sub-category Performance
- Highest sub-category profit: Copiers — **$55,617.82**.
- Largest sub-category loss: Tables — **-$17,725.48**.
- Top product by revenue: Canon imageCLASS 2200 Advanced Copier — **$61,599.82**.

### Regional Performance
The West region led the analyzed records with **$713,471.34** in revenue and **$106,021.15** in profit.

## Business Recommendations
1. Review high-discount transactions and strengthen discount approval controls.
2. Investigate Furniture profitability, especially Tables and other loss-making sub-categories.
3. Study the West region's performance to identify practices that may be useful elsewhere.
4. Review product-level revenue and profit together before making assortment decisions.

## Data Integrity Note
The original Excel source contains **9,994 records**. The MySQL analysis table contains **9,694 records** because 300 source row IDs were not present after import; the reason for this discrepancy has not been established. Excel dashboard KPIs and SQL findings are therefore reported separately. SQL findings are based on the 9,694 available records.
