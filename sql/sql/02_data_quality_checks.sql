-- SQL Server QA examples for the synthetic UAE brokerage dataset.
-- Assumes CSV data has been loaded into stg tables created by 01_create_staging_tables.sql.

-- 1. Project/community mismatch: property master vs linked project.
SELECT COUNT_BIG(*) AS ProjectCommunityMismatchRows
FROM stg.DimProperty p
JOIN stg.DimProject pr ON p.ProjectID = pr.ProjectID
WHERE ISNULL(p.CommunityID, '') <> ISNULL(pr.CommunityID, '');

-- 2. Campaign touchpoints outside campaign flight dates.
SELECT COUNT_BIG(*) AS TouchpointsOutsideCampaignFlight
FROM stg.BridgeLeadCampaign b
JOIN stg.DimCampaign c ON b.CampaignID = c.CampaignID
WHERE TRY_CONVERT(datetime2, b.TouchpointDateTime) <
      TRY_CONVERT(datetime2, c.CampaignStartDate)
   OR TRY_CONVERT(datetime2, b.TouchpointDateTime) >
      TRY_CONVERT(datetime2, c.CampaignEndDate);

-- 3. Completed transaction exists on/before snapshot date, but snapshot is not marked sold.
WITH CompletedSales AS (
    SELECT PropertyID, MIN(TRY_CONVERT(date, TransactionDate)) AS FirstCompletedSaleDate
    FROM stg.FactTransaction
    WHERE TransactionStatus = 'Completed'
    GROUP BY PropertyID
),
Snapshots AS (
    SELECT s.*,
           TRY_CONVERT(date, CONVERT(varchar(8), TRY_CONVERT(int, s.SnapshotDateKey)), 112) AS SnapshotDate
    FROM stg.FactInventorySnapshot s
)
SELECT COUNT_BIG(*) AS SoldStateConflictRows
FROM Snapshots s
JOIN CompletedSales t ON s.PropertyID = t.PropertyID
WHERE s.SnapshotDate >= t.FirstCompletedSaleDate
  AND LOWER(s.IsSold) NOT IN ('true', '1', 'yes');

-- 4. Agent allocation percentages should total 100 per transaction.
SELECT TransactionID, SUM(TRY_CONVERT(decimal(18,6), AgentAllocationPercentage)) AS AllocationPct
FROM stg.BridgeTransactionAgent
GROUP BY TransactionID
HAVING ABS(SUM(TRY_CONVERT(decimal(18,6), AgentAllocationPercentage)) - 100.0) > 0.01;

-- 5. Commission arithmetic: gross = agent payout + deductions + brokerage net.
SELECT CommissionID, TransactionID
FROM stg.FactCommission
WHERE ABS(
    TRY_CONVERT(decimal(19,4), GrossCommissionAED)
    - TRY_CONVERT(decimal(19,4), AgentCommissionTotalAED)
    - TRY_CONVERT(decimal(19,4), OtherDeductionsAED)
    - TRY_CONVERT(decimal(19,4), BrokerageNetCommissionAED)
) > 0.01;

-- 6. Primary attribution uniqueness per lead.
SELECT LeadID, COUNT_BIG(*) AS PrimaryTouchCount
FROM stg.BridgeLeadCampaign
WHERE LOWER(IsPrimaryAttribution) IN ('true', '1', 'yes')
GROUP BY LeadID
HAVING COUNT_BIG(*) <> 1;
