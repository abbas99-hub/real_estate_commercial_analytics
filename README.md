# UAE Real Estate Brokerage — CRM & Commercial Intelligence

An end-to-end business intelligence solution for a UAE real estate brokerage. The project connects CRM, lead management, agent performance, property inventory, marketing, transactions, customers, and commission reporting into a structured commercial intelligence model.

<img width="1357" height="688" alt="Power bi screenshot-1" src="https://github.com/user-attachments/assets/6d0f75cd-05b3-431a-a8fc-04808b88fe29" />

<img width="1357" height="689" alt="Power bi screenshot-2" src="https://github.com/user-attachments/assets/5b39093d-8dc3-4302-ac72-32e2a23c0f2d" />

<img width="1357" height="665" alt="Power bi screenshot-3" src="https://github.com/user-attachments/assets/3d2897d0-1664-45d3-a79a-579b5d9769f5" />

<img width="1357" height="672" alt="Power bi screenshot-4" src="https://github.com/user-attachments/assets/528d3f99-c9c3-48ec-9518-31713bc4dc17" />

<img width="1357" height="667" alt="Power bi screenshot-5" src="https://github.com/user-attachments/assets/4a3440a6-7da6-425d-8bc3-d35377dc0bd8" />

<img width="1357" height="665" alt="Power bi screenshot-6" src="https://github.com/user-attachments/assets/547287f6-183e-46bc-b613-aa3192d0a3ec" />

---

## 1. Business statement

UAE real estate brokerages typically manage customer enquiries, lead follow-ups, agent activities, property listings, transactions, marketing expenditure and commission collections across multiple systems and spreadsheets.

When these datasets are disconnected, management may struggle to answer fundamental questions:

- Which lead sources generate qualified opportunities and completed transactions?
- Where are leads being delayed or lost in the sales funnel?
- Which agents and teams contribute the most **allocated** GTV and commission?
- Are marketing campaigns producing commercial outcomes relative to spend?
- Which property types, communities and projects are driving sales?
- How much commission has been earned, received and remains outstanding?
- Which customers return and contribute repeat transaction value?

The business problem is not simply a lack of dashboards. It is the lack of a consistent, connected view of commercial performance from lead acquisition through revenue collection.

## 2. Proposed solution

Build a Power BI commercial intelligence solution on a structured 27-table relational dataset. Use Power Query for ingestion and preparation, a dimensional semantic model for analysis, DAX for business KPIs, and a consistent executive dashboard design.

The solution is designed to help business owners, CEOs, sales directors, commercial managers, marketing managers, CRM leaders and finance teams:

1. Monitor brokerage performance and target achievement.
2. Understand lead funnel health and conversion bottlenecks.
3. Compare agent and team performance using allocated transaction values.
4. Review marketing acquisition efficiency and attribution.
5. Monitor property inventory and sales mix.
6. Understand customer value and repeat business.
7. Reconcile commission earned, agent allocations, brokerage share, and collections.

## 3. Project scope and dataset facts

| Attribute | Project specification |
|---|---|
| Business domain | UAE real estate brokerage |
| Geography | All seven UAE emirates; Dubai-led distribution |
| Property markets | Off-plan and secondary |
| Property categories | Residential and commercial |
| Currency | AED |
| Event reporting cutoff | 2 November 2026 |
| Calendar horizon | Through 31 December 2026 |
| Data model | 16 dimensions, 8 facts, 3 bridges |
| Total clean rows | 349,609 across 27 tables |
| Data quality audit | 93 checks: 90 passed, 3 failed |

The date dimension extends beyond the actual event cutoff for future planning and target reporting.

## 4. Seven analytical subject areas

### 1 — Executive Commercial Overview
**Business question:** Are we achieving sales and commission goals, and which markets contribute to performance?

**KPIs:** Completed deals, Gross Transaction Value (GTV), average deal size, gross commission, brokerage net commission, target achievement, commission collection rate, pending transaction value and emirate/market mix.

### 2 — Lead Funnel & CRM Intelligence
**Business question:** Where are enquiries progressing, slowing down or being lost?

**KPIs:** Valid leads, qualified leads, qualification rate, contact rate, lead conversion rate, qualified conversion rate, average first response time, open pipeline value, lead aging, overdue follow-ups and lost reasons.

### 3 — Agent & Team Performance
**Business question:** Which agents and teams convert activity into completed commercial outcomes?

**KPIs:** Allocated agent GTV, allocated agent commission, allocated deal equivalents, agent ranking, deals per agent, activities per lead, viewings per agent and target achievement.

### 4 — Marketing & Portal ROI
**Business question:** Which campaigns and acquisition sources appear to generate valuable opportunities?

**KPIs:** Marketing spend, planned budget, budget utilization, primary attributed leads, qualified attributed leads, cost per primary lead, cost per qualified lead, attributed deals, cost per attributed deal, attributed GTV, attributed gross commission and marketing ROAS / ROI.


### 5 — Property, Inventory & Project Intelligence
**Business question:** Which properties, communities and market segments are moving through the inventory lifecycle?

**KPIs:** Available inventory units and value, reserved units, sold units, average active days on market, 90+ day inventory, average sale price per square foot, off-plan GTV and secondary GTV.

### 6 — Customer Intelligence
**Business question:** Which customer segments generate value and repeat transactions?

**KPIs:** Transacting customers, repeat transacting customers, repeat customer rate, average deals per buyer, customer GTV per buyer, customer lifetime GTV and high-value customers.

### 7 — Commission & Revenue Intelligence
**Business question:** How much commission is earned, allocated, retained and collected?

**KPIs:** Gross commission, agent commission payout, brokerage gross share, other deductions, brokerage net commission, amount received, outstanding commission and collection rate.

**Page architecture note:** The dashboard specification has six main report pages. Commission & Revenue Intelligence is the seventh analytical subject area and can be shown as a dedicated section within the Executive page or expanded into a seventh physical report page.

## 5. Power BI report page design

The existing six-page design specification is documented in [`powerbi/model/Dashboard_Design.md`](powerbi/model/Dashboard_Design.md).

| Page | Report page | Primary audience question |
|---|---|---|
| 1 | Executive Commercial Overview | Are we meeting commercial goals? |
| 2 | Lead Funnel & Conversion | Where are leads being lost? |
| 3 | Agent & Team Performance | Who is converting activity into sales? |
| 4 | Marketing & Portal ROI | Which acquisition activity is effective? |
| 5 | Property, Inventory & Project Intelligence | Which inventory is moving? |
| 6 | Customer & CRM Intelligence | Which customers return and generate value? |

Commission and collection measures are included in the DAX packs and executive design; a separate page can be added after implementation.

## 6. Data model

The dataset contains 27 CSV tables:

- **16 dimensions:** date, geography, customer, agent, team, property, project, developer, campaign, lead source, property type, transaction type, commission rules and lookup tables.
- **8 facts:** lead, activity, viewing, transaction, commission, monthly targets, marketing spend and inventory snapshots.
- **3 bridges:** transaction-agent allocation, lead-campaign touchpoints and customer-property interactions.

See:
- [`docs/DataDictionary.csv`](docs/DataDictionary.csv)
- [`docs/Relationship_Map.csv`](docs/Relationship_Map.csv)
- [`docs/Table_Manifest.csv`](docs/Table_Manifest.csv)
- [`powerbi/model/Relationship_Design.md`](powerbi/model/Relationship_Design.md)

### Important modelling rules

- Use distinct transaction IDs when counting deals.
- Exclude cancelled transactions from completed-sales metrics.
- Separate GTV, gross commission, brokerage net commission, and cash received.
- Allocate agent GTV using `BridgeTransactionAgent[AgentAllocationPercentage] / 100`; never assign the full transaction value to every participating agent.
- Use one primary campaign attribution for primary-touch reporting; do not sum full commission across every touchpoint.
- Treat inventory as a point-in-time snapshot and select one snapshot date.
- Monthly target and marketing facts use month-grain keys; handle month-level filtering deliberately.
- Avoid ambiguous active relationship paths. Validate relationship direction and date roles before publishing.

## 7. Technology stack

- **Microsoft Power BI:** semantic model, DAX measures, report pages and interactive analysis.
- **Power Query M:** CSV ingestion, data typing and transformation.
- **SQL Server-compatible SQL:** optional staging and data quality checks.
- **Markdown / CSV documentation:** business requirements, KPI catalogue, data dictionary and validation records.

## 8. Repository structure

```text
real_estate_commercial_analytics/
├── README.md
├── .gitignore
├── docs/
│   ├── business_requirements.md
│   ├── implementation_guide.md
│   ├── release_status.md
│   ├── architecture.md
│   ├── DataDictionary.csv
│   ├── KPIDefinitions.csv
│   ├── Relationship_Map.csv
│   └── Table_Manifest.csv
├── powerbi/
│   ├── dax/
│   │   ├── phase_b/
│   │   └── phase_c/
│   ├── model/
│   ├── power_query/
│   │   ├── functions/
│   │   └── queries/
│   ├── report/
│   └── theme/
├── sql/
└── assets/
    └── screenshots/
```

## 9. Repository contents and PBIX note

This repository contains KPI and data documentation, Phase B and Phase C DAX packs, theme, model design, validation evidence, Power Query starter queries and SQL staging / QA scripts.

## 10. Data disclaimer

Official UAE property-market data inspire all records and business names in the dataset.
