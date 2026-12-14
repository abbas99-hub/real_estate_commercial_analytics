# Phase C model and attribution rules

## Required active relationships (single-direction)

- DimAgent[AgentID] (1) -> BridgeTransactionAgent[AgentID] (*)
- FactTransaction[TransactionID] (1) -> BridgeTransactionAgent[TransactionID] (*)
- DimCampaign[CampaignID] (1) -> BridgeLeadCampaign[CampaignID] (*)
- FactTransaction[TransactionID] (1) -> FactCommission[TransactionID] (1)
- DimDate[Date] (1) -> FactTransaction[TransactionDate] (*)
- DimDate[Date] (1) -> FactLead[LeadDate] (*)
- DimDate[DateKey] (1) -> FactInventorySnapshot[SnapshotDateKey] (*)
- DimDate[DateKey] (1) -> FactMarketingSpend[MonthDateKey] (*)
- DimDate[DateKey] (1) -> FactMonthlyTargets[MonthDateKey] (*)

Do not create a bidirectional agent/transaction path. For agent-level revenue use the bridge and allocated amounts. Avoid active FactLead -> FactTransaction relationships if they create multiple customer paths.

## Marketing attribution

**Primary attribution**: filter `BridgeLeadCampaign[IsPrimaryAttribution] = TRUE()` and use `TREATAS` of lead IDs into `FactLead` or `FactTransaction`. The bridge's primary campaign determines campaign credit, not `FactLead[CampaignID]` unless explicitly reconciled.

**Assisted attribution**: any nonprimary campaign touch. Assisted counts are not additive across campaigns. Never add assisted and primary attributed GTV.

**Attribution time**: use a lead acquisition cohort or transaction completion period deliberately. The standard model date slicer filters both FactLead and FactTransaction, so cohort metrics require a dedicated disconnected reporting date/role-playing date to prevent unintended dual-date intersections.

**ROI definition**: `(primary-attributed earned gross commission - marketing spend) / marketing spend`. This is gross-commission contribution ROI, not net profit. Agent payouts and overhead are not deducted.

## Inventory

Use most recent snapshot <= selected as-of date. Do not SUM stock levels across snapshot dates. Correct snapshot chronology before certification.

## Agent allocation

Agent allocated GTV = sum completed transaction value * allocation percent / 100. Agent commission = bridge agent commission on completed transactions. Agent participation deals are distinct and non-additive across agents; allocated deal equivalents are additive.

## Customer repeat rate

The provided repeat customer metric counts two or more completed deals **within selected period**. A lifetime version must ignore the transaction-date filter while respecting the customer cohort definition.
