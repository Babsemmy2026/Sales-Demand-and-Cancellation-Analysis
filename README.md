# Sales-Demand-and-Cancellation-Analysis
SQL and Power BI analysis of 2025 sales demand, order cancellations, product performance and discounting for Kora Workplace Supply Ltd.
# Kora Workplace Supply Ltd. | Sales Demand and Cancellations Analysis

## Project Overview

This project analyses 2025 sales orders for Kora Workplace Supply Ltd., a fictional Nigerian workplace supplies company.

The objective was to understand how much order demand remained after cancellations, identify where cancellations were concentrated, evaluate discounting practices and provide evidence-based recommendations to support commercial decision-making.

The analysis was conducted using **MySQL Workbench** for data exploration and SQL analysis, and **Power BI Desktop** for data modelling, visualisation and dashboard development.

**Project organised by:** CadencePlus Solutions  
**Dataset:** Kora Starter Database – Synthetic Training Data  
**Analysis Period:** January–December 2025  
**Currency:** Nigerian Naira (NGN)

---

## Business Problem

Kora's Commercial Manager wanted to understand where account-management attention should be directed in the next quarter.

The analysis focused on six business questions:

1. How did monthly order volumes and order values change throughout 2025?
2. Which product categories generated the highest non-cancelled order values, and how did their rankings compare by requested quantity?
3. Which distribution centres had the highest cancellation rates?
4. What were the weighted discount rates across product categories?
5. How did customer locations compare with the regions of their fulfilling branches?
6. What actions could management take based on the findings?

---

## Dataset

The analysis used seven related tables:

| Table | Description |
|---|---|
| Orders | Order-level information, including dates, status, sales channel and cancellation reason |
| Order Lines | Product-level quantities, prices, discounts and order values |
| Products | Product names, categories and units of measurement |
| Customers | Customer reference information and geographical locations |
| Branches | Distribution centre information |
| Regions | Geographical region reference data |
| Deliveries | Delivery and fulfilment information |

The dataset contains:

- 6,001 orders
- 15,491 order lines
- 1,100 customers
- 54 products
- 6 branches
- 6 regions
- 6,408 delivery consignments

The dataset is synthetic and should not be interpreted as actual company or market performance.

---

## Tools and Technologies

- **MySQL Workbench:** Data exploration, SQL queries, aggregation, joins, window functions and validation.
- **Power BI Desktop:** Data modelling, DAX measures, interactive reporting and dashboard development.
- **Microsoft Excel:** Supporting data inspection and validation where required.

---

## Key Findings

### 1. Order Cancellations

A total of 6,001 orders were recorded, of which 219 were cancelled.

- Cancellation rate: **3.65%**
- Cancelled order value: approximately **₦604.08 million**
- Non-cancelled order value: approximately **₦17.11 billion**

The cancelled order value represents the value attached to cancelled orders. It should not be interpreted as confirmed lost revenue because the dataset does not establish whether those sales were recovered through replacement orders.

### 2. Cancellation Reasons

Credit holds were the largest cancellation category.

| Cancellation Reason | Orders | Share of Cancellations |
|---|---:|---:|
| Credit hold | 89 | 40.64% |
| Customer changed requirements | 73 | 33.33% |
| Stock unavailable | 57 | 26.03% |
| **Total** | **219** | **100%** |

Credit holds accounted for approximately ₦286.71 million in cancelled order value.

### 3. Branch-Level Cancellation Patterns

Enugu recorded the highest cancellation rate at **4.18%**, with 22 cancellations from 526 orders.

Lagos recorded the highest cancellation volume, with **120 cancellations** from 3,382 orders.

This distinction matters because cancellation rates and cancellation volumes highlight different management priorities.

### 4. Discounting Analysis

The analysis identified a concentration of discount value in the Lagos Contract channel.

- Non-cancelled Contract orders: 947
- Gross order value: approximately ₦12.72 billion
- Discount value: approximately ₦2.93 billion
- Weighted discount rate: **23.05%**

Lagos was the only branch with Contract orders in the dataset. Therefore, the result should not be presented as evidence that Lagos discounts more heavily than other branches.

The findings indicate an area for further review of contract pricing, discount approvals and gross margins.

### 5. Product Category Rankings

The ranking by order value differed from the ranking by requested quantity.

For example:

- Fit-out ranked first by non-cancelled order value but fifth by requested quantity.
- Seating ranked first by requested quantity but fourth by order value.

Quantities across categories are not directly comparable because products may use different units of measurement.

---

## Business Recommendations

### Priority 1: Investigate Credit-Hold Cancellations

Credit holds accounted for 40.64% of all cancellations and approximately ₦286.71 million in cancelled order value.

Management should review the customer credit approval process, outstanding credit restrictions and the timing of credit checks.

**Suggested monitoring measures:**
- Credit-hold cancellations by branch and sales channel.
- Cancelled order value associated with credit holds.
- Frequency of credit restrictions among active customers.

### Priority 2: Review Lagos Contract Discount Governance

The Lagos Contract channel recorded approximately ₦2.93 billion in discounts across non-cancelled orders.

Management should review contract pricing arrangements, discount approval limits and product-level margins before making pricing changes.

**Suggested monitoring measures:**
- Weighted discount rate by product and customer.
- Gross margin after discounts.
- Discount approvals by value and frequency.
- Profitability of contract orders.

---

## Power BI Dashboard

The Power BI dashboard presents the key performance indicators and analysis in a single report page.

It includes five visuals:

1. KPI summary.
2. Monthly order value trend.
3. Top three product categories by non-cancelled order value.
4. Cancellation rate by distribution centre.
5. Weighted discount rate by product category.

Interactive filters allow users to explore performance by month, sales channel and distribution centre.

**Dashboard preview:**

<img width="640" height="341" alt="image" src="https://github.com/user-attachments/assets/e18e6fb7-f234-4301-9119-bcc861677327" />

---

## Methodology and Data Quality

The analysis maintained the correct data grain to prevent duplicated calculations:

- Orders were used for order-level measures.
- Order Lines were used for product and financial measures.
- Deliveries were treated as individual consignments rather than orders.

Key calculations included:

**Cancellation Rate**

Cancelled Orders ÷ Total Orders × 100

**Weighted Discount Rate**

Total Discount Value ÷ Total Gross Order Value × 100

**Data Quality Checks**

- Duplicate primary keys checked across the seven tables.
- Orphan records checked across tested relationships.
- Missing values checked in critical fields.
- Financial values reconciled against dataset control totals.
- SQL calculations compared with corresponding Power BI results.

The analysis covers orders placed between January and December 2025.

---

## Limitations

- The dataset does not contain sufficient product cost and gross margin information to establish discount profitability.
- Non-cancelled order value is not necessarily recognised revenue, invoiced sales or cash collected.
- Cancellation reasons identify recorded categories but do not independently establish the underlying root causes.
- The analysis covers one year and cannot establish long-term trends.
- The dataset does not establish whether cancelled orders were recovered through subsequent sales.

---

## Repository Contents

```text
Kora-Sales-Demand-and-Cancellations/
│
├── README.md
├── sql/
├── dashboard/
├── reports/
└── data/
```

---

## Acknowledgement

The Kora Starter Database is synthetic training data provided by **CadencePlus Solutions**.

This project was completed for learning and portfolio development purposes. The dataset and findings are fictional and should not be interpreted as actual business performance.

---

## Author

**Barbara Dixon**  
Aspiring Data Analyst

Skills demonstrated: SQL, MySQL, Power BI, data validation, data modelling, business analysis and data storytelling.
