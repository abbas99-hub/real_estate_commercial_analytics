# Phase C — Advanced Commercial Analytics and Attribution

This is a **DAX implementation pack**, not a modified PBIX. Your local Phase B model is untouched.

## Scope

- Actual CSV headers inspected from `UAE_Brokerage_01_Clean_Data.zip`.
- Phase C measures are prefixed `C |` to avoid overwriting existing Phase B measures.
- DAX expressions assume the relationship design described in `Model_and_Attribution_Guide.md`.
- Measures referencing Phase B require the exact base measure names: `[Gross Transaction Value AED]`, `[Completed Deals]`, `[GTV QoQ Growth %]`, `[Deal Target Achievement]`. Adapt names if yours differ.
- These expressions are **not compiled or executed inside Power BI Desktop**; import/test in a copy of your PBIX.

## Installation

1. Back up your PBIX.
2. Verify model relationships, particularly FactTransaction to BridgeTransactionAgent, DimCampaign to BridgeLeadCampaign, and transaction to commission.
3. Add expressions in the `Measure_Catalogue.csv` to `_Measures`, grouped by DisplayFolder.
4. Validate against the CSV independent control totals in `Reconciliation_Controls.csv`.
5. Do not publish marketing ROI or inventory snapshot metrics as certified until defects are corrected.

## Cautions

- Marketing: campaign touchpoints outside campaign dates and spend outside campaign run dates invalidate certified ROI.
- Inventory: snapshot status chronology conflicts with completed transactions.
- Projects: community geography conflicts.
- CRM conversion flags do not consistently match completed transactions.
- Monthly target facts are month-grain, while DimDate is day-grain; arbitrary partial-month filtering needs a dedicated month model.
- The selected reporting cutoff is 2026-11-02.
