# Model guidance
- Use conformed dimensions and single-direction one-to-many relationships.
- For agent revenue, multiply transaction value by BridgeTransactionAgent.AgentAllocationPercentage/100; never repeat full deal value per agent.
- Count completed deals using DISTINCTCOUNT(TransactionID) filtered to Completed.
- Distinguish completed sales value, earned gross commission, brokerage net commission, and cash received.
- For marketing ROI, use one primary lead-campaign touchpoint and check timing; avoid summing full commission for every touchpoint.
- Use snapshot dates for point-in-time inventory.
- Calendar extends to December 2026 but actual business events stop November 2, 2026.
- Dashboard palette: #0b132b #1C2541 #3A506B #5BC0DE #F4D6B0 #D97706.
