# Phase 5 | Six-page dark-glassmorphism dashboard design

## Theme tokens
Canvas `#0b132b` · surface `#1C2541` · elevated card `#3A506B` · primary accent `#5BC0DE` · warm highlight `#F4D6B0` · caution `#D97706`.

Typography: Segoe UI, Aptos, or Inter. 16:9 pages (1280×720), 32 px outer margin, 16 px card spacing, 12–16 px card radius, low-opacity borders. Avoid unsupported transparent blur claims: Power BI native shapes can simulate glass with semitransparent panels and soft shadows. Use 3–5 cards in first row and 2–4 charts per page. All money AED, compact M/B formatting. Consistent global slicers: Year/Quarter/Month, Emirate, MarketType, PropertyCategory, Team; page-specific slicers as below.

## 1 | Executive Commercial Overview
**Question:** Are we meeting sales and commission goals?
- KPI row: Completed Deals, Gross Transaction Value, Brokerage Net Commission, Commission Collection Rate, Pending Transaction Value.
- Visuals: monthly GTV + net commission combo chart; target vs actual; GTV by emirate; transaction status breakdown; commission waterfall from gross to agent payout to brokerage net.
- Interaction: selecting an emirate updates GTV and deal views; tooltip explains completed vs pending basis.
- Business callout: largest revenue gap and overdue receivables.

## 2 | Lead Funnel & Conversion
**Question:** Where are leads being lost?
- KPI row: Total Valid Leads, Qualified Leads, Lead Conversion Rate, Average First Response Minutes, Open Pipeline Value.
- Visuals: stage funnel, source × stage matrix, lead cohort trend, loss reasons, response-time buckets.
- Slicers: source, agent, priority, cohort month. Explicit observation-window warning for recent cohorts.
- Drillthrough: LeadID, activity history and viewing history.

## 3 | Agent & Team Performance
**Question:** Which agents convert activity into completed sales?
- KPI row: Allocated Agent GTV, Allocated Agent Commission, Allocated Agent Deals, Deal Target Achievement, Completed Viewings.
- Visuals: ranked agents, team target variance, scatterplot activities vs deals, agent conversion funnel, allocation breakdown.
- Slicers: team, agent level, emirate. Never multiply full transaction GTV across multiple allocated agents.

## 4 | Marketing & Portal ROI
**Question:** Which sources and campaigns deliver profitable leads?
- KPI row: Marketing Spend, Campaign Primary Leads, Cost per Primary Lead, Campaign Completed Deals, Campaign ROI.
- Visuals: spend vs attributed gross commission, lead-source conversion, campaign performance matrix, monthly CPL and CPA trend, first/last touch comparison.
- Slicers: source category, campaign type, month. **Provisional:** campaign flight-date audit failed; withhold ROI from published portfolio until repaired.

## 5 | Property, Inventory & Project Intelligence
**Question:** Which stock is selling and where are bottlenecks?
- KPI row: Available Inventory Units, Reserved Inventory Units, Sold Inventory Units, Average Active Days on Market, Average Completed Sale Price.
- Visuals: snapshot inventory status trend, sales by community, off-plan vs secondary, project progress vs target, price distribution.
- Slicers: snapshot date, emirate, community, property type, market type. **Blocked:** snapshot sold-state and project geography defects must be repaired before certification.

## 6 | Customer & CRM Intelligence
**Question:** Which customers need attention and which segments return?
- KPI row: Transacting Customers, Repeat Customer Rate, Overdue Follow Ups, Leads Without Activity, Customer Revenue per Buyer.
- Visuals: customer segment contribution, repeat customer distribution, follow-up aging, customer-property interest matrix, customer acquisition cohort.
- Drillthrough: fictional customer profile with CRM touchpoints and completed sales.

## Navigation and presentation
Top navigation tabs 1–6; page subtitle states business question; footer states `Synthetic portfolio dataset | As of 02 Nov 2026`. Use concise contextual insights, dynamic titles, drillthrough and a measure glossary tooltip. Use an issue-warning icon on provisional pages, not an unqualified 'validated' label.
