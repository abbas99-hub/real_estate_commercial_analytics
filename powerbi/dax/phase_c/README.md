# Phase C — Advanced Commercial Analytics and Attribution

This is a **DAX implementation pack**
## Scope

- Measures referencing Phase B require the exact base measure names: `[Gross Transaction Value AED]`, `[Completed Deals]`, `[GTV QoQ Growth %]`, `[Deal Target Achievement]`. 

## Installation

1. Back up your PBIX.
2. Verify model relationships, particularly FactTransaction to BridgeTransactionAgent, DimCampaign to BridgeLeadCampaign, and transaction to commission.
3. Add expressions in the `Measure_Catalogue.csv` to `_Measures`, grouped by DisplayFolder.
