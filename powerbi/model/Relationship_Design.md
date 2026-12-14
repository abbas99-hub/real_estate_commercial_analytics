# Phase 5 | Power BI semantic model

## Import and model
Import **03_Clean** tables. Disable auto date/time. Set DimDate[Date] to Date and mark as date table; use YYYYMMDD integer DateKey in the relationships. Make a separate `DimMonth` (distinct first-of-month DateKey from DimDate) if monthly reporting is extensive. Use one-to-many, single-direction relationships from dimensions to facts; do not activate ambiguous parallel paths.

### Active relationships (recommended)
| One | Many | Notes |
|---|---|---|
| DimDate[DateKey] | FactInventorySnapshot[SnapshotDateKey] | Snapshot reporting date |
| DimDate[Date] | FactLead[LeadDate] | Convert text to Date in Power Query |
| DimDate[Date] | FactTransaction[TransactionDate] | Convert text to Date |
| DimDate[DateKey] | FactMonthlyTargets[MonthDateKey] | Monthly fact keys are YYYYMM01 |
| DimDate[DateKey] | FactMarketingSpend[MonthDateKey] | Monthly fact keys are YYYYMM01 |
| DimCustomer[CustomerID] | FactLead[CustomerID] | Customer lead relationship |
| DimCustomer[CustomerID] | FactTransaction[CustomerID] | Customer transaction relationship |
| DimAgent[AgentID] | FactLead[AssignedAgentID] | Primary lead agent |
| DimAgent[AgentID] | BridgeTransactionAgent[AgentID] | Allocation agent |
| DimAgent[AgentID] | FactActivity[AgentID] | Activity owner |
| DimAgent[AgentID] | FactViewing[AgentID] | Viewing owner |
| DimAgent[AgentID] | FactMonthlyTargets[AgentID] | Target owner |
| DimSalesTeam[TeamID] | DimAgent[TeamID] | Avoid redundant active team paths |
| DimProperty[PropertyID] | FactTransaction[PropertyID] | Sales by property |
| DimProperty[PropertyID] | FactInventorySnapshot[PropertyID] | Inventory |
| DimProject[ProjectID] | DimProperty[ProjectID] | Project to inventory |
| DimCampaign[CampaignID] | BridgeLeadCampaign[CampaignID] | Attribution bridge |
| DimCampaign[CampaignID] | FactMarketingSpend[CampaignID] | Spend |
| DimLeadSource[LeadSourceID] | FactLead[LeadSourceID] | Lead source |
| FactTransaction[TransactionID] | FactCommission[TransactionID] | 1:1 optional; can use TREATAS instead |
| FactTransaction[TransactionID] | BridgeTransactionAgent[TransactionID] | Transaction allocation; one-direction |

**Important:** The above is a *logical* relationship inventory, not an instruction to activate every listed relationship. Paths through customer, property, project, agent and transaction can become ambiguous. Use role-playing dimension copies (DimLeadAgent, DimTransactionAgent, DimActivityAgent), disconnected slicers + TREATAS, or inactive relationships + USERELATIONSHIP. Validate filtering per page before enabling cross-filter interactions. For transaction-agent allocations, use the supplied allocation measures rather than summing full transaction value by agent.

### Power Query transformations
- Parse all ISO date/datetime columns with explicit en-US or invariant locale.
- Convert string TRUE/FALSE columns to Boolean.
- Convert AED to fixed decimal/currency, rates to decimal number, IDs to text.
- DateKey / MonthDateKey are integers YYYYMMDD; do not confuse with YYYYMM.
- Create `DimMonth` with MonthStartDateKey = YYYYMM01, YearMonth, Year, MonthNumber.
- Hide technical keys, raw bridge columns and duplicate transaction/commission amounts from report view.
- Use a disconnected `As Of Date` slicer for inventory point-in-time, defaulting to 2026-11-02. Explicitly filter FactInventorySnapshot to exactly one date.

### Caveats
- Project/community hierarchy currently fails Phase 4 audit; do not use project drill-down as certified.
- Campaign flight-date integrity currently fails; campaign ROI is provisional.
- Sold-state inventory reconciliation currently fails; snapshot-based absorption is blocked.
- FactCommission headers include pending/cancelled records with nominal gross commission amounts; always filter CommissionStatus = Earned for earned metrics.
- No measure here has been compiled in Power BI Desktop; test the DAX against the actual relationship choices.
