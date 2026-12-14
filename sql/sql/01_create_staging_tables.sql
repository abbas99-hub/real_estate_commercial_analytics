-- SQL Server staging DDL generated from the 27 clean CSV headers.
-- Landing columns are NVARCHAR(MAX) intentionally: apply explicit typed casts in curated views.
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'stg') EXEC('CREATE SCHEMA stg');
GO
IF OBJECT_ID(N'stg.DimActivityType', N'U') IS NOT NULL DROP TABLE stg.[DimActivityType];
CREATE TABLE stg.[DimActivityType] (
    [ActivityTypeID] NVARCHAR(MAX) NULL,
    [ActivityTypeName] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimAgent', N'U') IS NOT NULL DROP TABLE stg.[DimAgent];
CREATE TABLE stg.[DimAgent] (
    [AgentID] NVARCHAR(MAX) NULL,
    [AgentName] NVARCHAR(MAX) NULL,
    [TeamID] NVARCHAR(MAX) NULL,
    [ManagerID] NVARCHAR(MAX) NULL,
    [JoiningDate] NVARCHAR(MAX) NULL,
    [EmploymentStatus] NVARCHAR(MAX) NULL,
    [AgentLevel] NVARCHAR(MAX) NULL,
    [Specialisation] NVARCHAR(MAX) NULL,
    [PrimaryLocation] NVARCHAR(MAX) NULL,
    [PropertyTypeSpecialisation] NVARCHAR(MAX) NULL,
    [CommissionSplitPercentage] NVARCHAR(MAX) NULL,
    [IsActive] NVARCHAR(MAX) NULL,
    [Email] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimCampaign', N'U') IS NOT NULL DROP TABLE stg.[DimCampaign];
CREATE TABLE stg.[DimCampaign] (
    [CampaignID] NVARCHAR(MAX) NULL,
    [CampaignName] NVARCHAR(MAX) NULL,
    [CampaignType] NVARCHAR(MAX) NULL,
    [LeadSourceID] NVARCHAR(MAX) NULL,
    [CampaignStartDate] NVARCHAR(MAX) NULL,
    [CampaignEndDate] NVARCHAR(MAX) NULL,
    [TargetAudience] NVARCHAR(MAX) NULL,
    [PropertyType] NVARCHAR(MAX) NULL,
    [CommunityID] NVARCHAR(MAX) NULL,
    [CampaignStatus] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimCommissionRule', N'U') IS NOT NULL DROP TABLE stg.[DimCommissionRule];
CREATE TABLE stg.[DimCommissionRule] (
    [CommissionRuleID] NVARCHAR(MAX) NULL,
    [MarketType] NVARCHAR(MAX) NULL,
    [PropertyCategory] NVARCHAR(MAX) NULL,
    [CommissionRate] NVARCHAR(MAX) NULL,
    [EffectiveFrom] NVARCHAR(MAX) NULL,
    [EffectiveTo] NVARCHAR(MAX) NULL,
    [RuleDescription] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimCommunity', N'U') IS NOT NULL DROP TABLE stg.[DimCommunity];
CREATE TABLE stg.[DimCommunity] (
    [CommunityID] NVARCHAR(MAX) NULL,
    [CommunityName] NVARCHAR(MAX) NULL,
    [EmirateID] NVARCHAR(MAX) NULL,
    [MarketSegment] NVARCHAR(MAX) NULL,
    [CommunityCategory] NVARCHAR(MAX) NULL,
    [IsActive] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimCustomer', N'U') IS NOT NULL DROP TABLE stg.[DimCustomer];
CREATE TABLE stg.[DimCustomer] (
    [CustomerID] NVARCHAR(MAX) NULL,
    [CustomerName] NVARCHAR(MAX) NULL,
    [CustomerType] NVARCHAR(MAX) NULL,
    [CustomerSegment] NVARCHAR(MAX) NULL,
    [PreferredEmirateID] NVARCHAR(MAX) NULL,
    [PreferredPropertyType] NVARCHAR(MAX) NULL,
    [CustomerRegistrationDate] NVARCHAR(MAX) NULL,
    [CustomerStatus] NVARCHAR(MAX) NULL,
    [IsRepeatCustomer] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimDate', N'U') IS NOT NULL DROP TABLE stg.[DimDate];
CREATE TABLE stg.[DimDate] (
    [DateKey] NVARCHAR(MAX) NULL,
    [Date] NVARCHAR(MAX) NULL,
    [Year] NVARCHAR(MAX) NULL,
    [Quarter] NVARCHAR(MAX) NULL,
    [MonthNumber] NVARCHAR(MAX) NULL,
    [MonthName] NVARCHAR(MAX) NULL,
    [MonthYear] NVARCHAR(MAX) NULL,
    [WeekNumber] NVARCHAR(MAX) NULL,
    [Day] NVARCHAR(MAX) NULL,
    [DayName] NVARCHAR(MAX) NULL,
    [IsWeekend] NVARCHAR(MAX) NULL,
    [FinancialYear] NVARCHAR(MAX) NULL,
    [FinancialQuarter] NVARCHAR(MAX) NULL,
    [IsPastDate] NVARCHAR(MAX) NULL,
    [IsReportingCutoff] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimDeveloper', N'U') IS NOT NULL DROP TABLE stg.[DimDeveloper];
CREATE TABLE stg.[DimDeveloper] (
    [DeveloperID] NVARCHAR(MAX) NULL,
    [DeveloperName] NVARCHAR(MAX) NULL,
    [DeveloperCategory] NVARCHAR(MAX) NULL,
    [HeadquartersEmirate] NVARCHAR(MAX) NULL,
    [IsActive] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimEmirate', N'U') IS NOT NULL DROP TABLE stg.[DimEmirate];
CREATE TABLE stg.[DimEmirate] (
    [EmirateID] NVARCHAR(MAX) NULL,
    [EmirateName] NVARCHAR(MAX) NULL,
    [RegionGroup] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimLeadSource', N'U') IS NOT NULL DROP TABLE stg.[DimLeadSource];
CREATE TABLE stg.[DimLeadSource] (
    [LeadSourceID] NVARCHAR(MAX) NULL,
    [LeadSourceName] NVARCHAR(MAX) NULL,
    [LeadSourceCategory] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimLeadStatus', N'U') IS NOT NULL DROP TABLE stg.[DimLeadStatus];
CREATE TABLE stg.[DimLeadStatus] (
    [LeadStatusID] NVARCHAR(MAX) NULL,
    [LeadStatusName] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimProject', N'U') IS NOT NULL DROP TABLE stg.[DimProject];
CREATE TABLE stg.[DimProject] (
    [ProjectID] NVARCHAR(MAX) NULL,
    [ProjectName] NVARCHAR(MAX) NULL,
    [DeveloperID] NVARCHAR(MAX) NULL,
    [CommunityID] NVARCHAR(MAX) NULL,
    [ProjectType] NVARCHAR(MAX) NULL,
    [LaunchDate] NVARCHAR(MAX) NULL,
    [ExpectedCompletionDate] NVARCHAR(MAX) NULL,
    [ActualCompletionDate] NVARCHAR(MAX) NULL,
    [TotalUnits] NVARCHAR(MAX) NULL,
    [ProjectStatus] NVARCHAR(MAX) NULL,
    [PaymentPlanType] NVARCHAR(MAX) NULL,
    [TargetSalesValueAED] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimProperty', N'U') IS NOT NULL DROP TABLE stg.[DimProperty];
CREATE TABLE stg.[DimProperty] (
    [PropertyID] NVARCHAR(MAX) NULL,
    [ProjectID] NVARCHAR(MAX) NULL,
    [PropertyReference] NVARCHAR(MAX) NULL,
    [PropertyType] NVARCHAR(MAX) NULL,
    [PropertyCategory] NVARCHAR(MAX) NULL,
    [MarketType] NVARCHAR(MAX) NULL,
    [CommunityID] NVARCHAR(MAX) NULL,
    [EmirateID] NVARCHAR(MAX) NULL,
    [BuildingName] NVARCHAR(MAX) NULL,
    [DeveloperID] NVARCHAR(MAX) NULL,
    [Bedrooms] NVARCHAR(MAX) NULL,
    [Bathrooms] NVARCHAR(MAX) NULL,
    [BuiltUpAreaSqFt] NVARCHAR(MAX) NULL,
    [PlotAreaSqFt] NVARCHAR(MAX) NULL,
    [ListingPriceAED] NVARCHAR(MAX) NULL,
    [OriginalListingPriceAED] NVARCHAR(MAX) NULL,
    [CurrentListingStatus] NVARCHAR(MAX) NULL,
    [ListingDate] NVARCHAR(MAX) NULL,
    [AvailabilityDate] NVARCHAR(MAX) NULL,
    [SoldDate] NVARCHAR(MAX) NULL,
    [AssignedAgentID] NVARCHAR(MAX) NULL,
    [IsOffPlan] NVARCHAR(MAX) NULL,
    [IsActive] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimPropertyType', N'U') IS NOT NULL DROP TABLE stg.[DimPropertyType];
CREATE TABLE stg.[DimPropertyType] (
    [PropertyTypeID] NVARCHAR(MAX) NULL,
    [PropertyTypeName] NVARCHAR(MAX) NULL,
    [PropertyCategory] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimSalesTeam', N'U') IS NOT NULL DROP TABLE stg.[DimSalesTeam];
CREATE TABLE stg.[DimSalesTeam] (
    [TeamID] NVARCHAR(MAX) NULL,
    [TeamName] NVARCHAR(MAX) NULL,
    [ManagerID] NVARCHAR(MAX) NULL,
    [EmirateID] NVARCHAR(MAX) NULL,
    [TeamType] NVARCHAR(MAX) NULL,
    [IsActive] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.DimTransactionType', N'U') IS NOT NULL DROP TABLE stg.[DimTransactionType];
CREATE TABLE stg.[DimTransactionType] (
    [TransactionTypeID] NVARCHAR(MAX) NULL,
    [TransactionTypeName] NVARCHAR(MAX) NULL,
    [MarketType] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactActivity', N'U') IS NOT NULL DROP TABLE stg.[FactActivity];
CREATE TABLE stg.[FactActivity] (
    [ActivityID] NVARCHAR(MAX) NULL,
    [LeadID] NVARCHAR(MAX) NULL,
    [AgentID] NVARCHAR(MAX) NULL,
    [ActivityDateTime] NVARCHAR(MAX) NULL,
    [ActivityType] NVARCHAR(MAX) NULL,
    [ActivityStatus] NVARCHAR(MAX) NULL,
    [ActivityOutcome] NVARCHAR(MAX) NULL,
    [DurationMinutes] NVARCHAR(MAX) NULL,
    [FollowUpRequired] NVARCHAR(MAX) NULL,
    [NextFollowUpDate] NVARCHAR(MAX) NULL,
    [NotesCategory] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactCommission', N'U') IS NOT NULL DROP TABLE stg.[FactCommission];
CREATE TABLE stg.[FactCommission] (
    [CommissionID] NVARCHAR(MAX) NULL,
    [TransactionID] NVARCHAR(MAX) NULL,
    [CommissionDate] NVARCHAR(MAX) NULL,
    [CommissionRate] NVARCHAR(MAX) NULL,
    [GrossCommissionAED] NVARCHAR(MAX) NULL,
    [AgentCommissionTotalAED] NVARCHAR(MAX) NULL,
    [BrokerageGrossShareAED] NVARCHAR(MAX) NULL,
    [OtherDeductionsAED] NVARCHAR(MAX) NULL,
    [BrokerageNetCommissionAED] NVARCHAR(MAX) NULL,
    [CommissionStatus] NVARCHAR(MAX) NULL,
    [InvoiceDate] NVARCHAR(MAX) NULL,
    [ExpectedPaymentDate] NVARCHAR(MAX) NULL,
    [ActualPaymentDate] NVARCHAR(MAX) NULL,
    [PaymentStatus] NVARCHAR(MAX) NULL,
    [AmountReceivedAED] NVARCHAR(MAX) NULL,
    [OutstandingCommissionAED] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactInventorySnapshot', N'U') IS NOT NULL DROP TABLE stg.[FactInventorySnapshot];
CREATE TABLE stg.[FactInventorySnapshot] (
    [PropertySnapshotID] NVARCHAR(MAX) NULL,
    [PropertyID] NVARCHAR(MAX) NULL,
    [SnapshotDateKey] NVARCHAR(MAX) NULL,
    [ListingStatus] NVARCHAR(MAX) NULL,
    [AvailabilityStatus] NVARCHAR(MAX) NULL,
    [ListingPriceAED] NVARCHAR(MAX) NULL,
    [DaysOnMarket] NVARCHAR(MAX) NULL,
    [IsReserved] NVARCHAR(MAX) NULL,
    [IsSold] NVARCHAR(MAX) NULL,
    [IsActiveListing] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactLead', N'U') IS NOT NULL DROP TABLE stg.[FactLead];
CREATE TABLE stg.[FactLead] (
    [LeadID] NVARCHAR(MAX) NULL,
    [LeadDate] NVARCHAR(MAX) NULL,
    [LeadTime] NVARCHAR(MAX) NULL,
    [LeadName] NVARCHAR(MAX) NULL,
    [CustomerID] NVARCHAR(MAX) NULL,
    [LeadSourceID] NVARCHAR(MAX) NULL,
    [CampaignID] NVARCHAR(MAX) NULL,
    [PropertyInterestID] NVARCHAR(MAX) NULL,
    [ProjectInterestID] NVARCHAR(MAX) NULL,
    [AssignedAgentID] NVARCHAR(MAX) NULL,
    [AssignedTeamID] NVARCHAR(MAX) NULL,
    [LeadType] NVARCHAR(MAX) NULL,
    [CustomerType] NVARCHAR(MAX) NULL,
    [PreferredLocation] NVARCHAR(MAX) NULL,
    [PreferredPropertyType] NVARCHAR(MAX) NULL,
    [BudgetMinAED] NVARCHAR(MAX) NULL,
    [BudgetMaxAED] NVARCHAR(MAX) NULL,
    [PreferredBedrooms] NVARCHAR(MAX) NULL,
    [LeadStatus] NVARCHAR(MAX) NULL,
    [LeadStage] NVARCHAR(MAX) NULL,
    [LeadPriority] NVARCHAR(MAX) NULL,
    [QualificationStatus] NVARCHAR(MAX) NULL,
    [FirstContactDateTime] NVARCHAR(MAX) NULL,
    [FirstResponseMinutes] NVARCHAR(MAX) NULL,
    [LastFollowUpDate] NVARCHAR(MAX) NULL,
    [NextFollowUpDate] NVARCHAR(MAX) NULL,
    [ExpectedDealValueAED] NVARCHAR(MAX) NULL,
    [LeadLostReason] NVARCHAR(MAX) NULL,
    [IsDuplicate] NVARCHAR(MAX) NULL,
    [IsConverted] NVARCHAR(MAX) NULL,
    [CreatedDate] NVARCHAR(MAX) NULL,
    [ModifiedDate] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactMarketingSpend', N'U') IS NOT NULL DROP TABLE stg.[FactMarketingSpend];
CREATE TABLE stg.[FactMarketingSpend] (
    [CampaignMonthID] NVARCHAR(MAX) NULL,
    [CampaignID] NVARCHAR(MAX) NULL,
    [MonthDateKey] NVARCHAR(MAX) NULL,
    [PlannedBudgetAED] NVARCHAR(MAX) NULL,
    [ActualSpendAED] NVARCHAR(MAX) NULL,
    [Impressions] NVARCHAR(MAX) NULL,
    [Clicks] NVARCHAR(MAX) NULL,
    [ReportedLeads] NVARCHAR(MAX) NULL,
    [ReportedQualifiedLeads] NVARCHAR(MAX) NULL,
    [ReportedAttributedTransactions] NVARCHAR(MAX) NULL,
    [ReportedAttributedCommissionAED] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactMonthlyTargets', N'U') IS NOT NULL DROP TABLE stg.[FactMonthlyTargets];
CREATE TABLE stg.[FactMonthlyTargets] (
    [AgentMonthTargetID] NVARCHAR(MAX) NULL,
    [AgentID] NVARCHAR(MAX) NULL,
    [TeamID] NVARCHAR(MAX) NULL,
    [MonthDateKey] NVARCHAR(MAX) NULL,
    [LeadTarget] NVARCHAR(MAX) NULL,
    [DealTarget] NVARCHAR(MAX) NULL,
    [CommissionTargetAED] NVARCHAR(MAX) NULL,
    [TargetVersion] NVARCHAR(MAX) NULL,
    [IsTargetFinal] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactTransaction', N'U') IS NOT NULL DROP TABLE stg.[FactTransaction];
CREATE TABLE stg.[FactTransaction] (
    [TransactionID] NVARCHAR(MAX) NULL,
    [LeadID] NVARCHAR(MAX) NULL,
    [CustomerID] NVARCHAR(MAX) NULL,
    [PropertyID] NVARCHAR(MAX) NULL,
    [ProjectID] NVARCHAR(MAX) NULL,
    [AgentID] NVARCHAR(MAX) NULL,
    [TeamID] NVARCHAR(MAX) NULL,
    [TransactionDate] NVARCHAR(MAX) NULL,
    [TransactionType] NVARCHAR(MAX) NULL,
    [MarketType] NVARCHAR(MAX) NULL,
    [PropertyType] NVARCHAR(MAX) NULL,
    [CommunityID] NVARCHAR(MAX) NULL,
    [TransactionValueAED] NVARCHAR(MAX) NULL,
    [AgreedSellingPriceAED] NVARCHAR(MAX) NULL,
    [DiscountAmountAED] NVARCHAR(MAX) NULL,
    [BrokerageCommissionRate] NVARCHAR(MAX) NULL,
    [GrossCommissionAED] NVARCHAR(MAX) NULL,
    [TransactionStatus] NVARCHAR(MAX) NULL,
    [PaymentStatus] NVARCHAR(MAX) NULL,
    [RegistrationStatus] NVARCHAR(MAX) NULL,
    [TransactionSource] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.FactViewing', N'U') IS NOT NULL DROP TABLE stg.[FactViewing];
CREATE TABLE stg.[FactViewing] (
    [ViewingID] NVARCHAR(MAX) NULL,
    [LeadID] NVARCHAR(MAX) NULL,
    [AgentID] NVARCHAR(MAX) NULL,
    [PropertyID] NVARCHAR(MAX) NULL,
    [ViewingDateTime] NVARCHAR(MAX) NULL,
    [ViewingStatus] NVARCHAR(MAX) NULL,
    [ViewingOutcome] NVARCHAR(MAX) NULL,
    [CustomerFeedback] NVARCHAR(MAX) NULL,
    [FollowUpRequired] NVARCHAR(MAX) NULL,
    [NextActionDate] NVARCHAR(MAX) NULL,
    [IsSecondViewing] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.BridgeCustomerProperty', N'U') IS NOT NULL DROP TABLE stg.[BridgeCustomerProperty];
CREATE TABLE stg.[BridgeCustomerProperty] (
    [CustomerID] NVARCHAR(MAX) NULL,
    [PropertyID] NVARCHAR(MAX) NULL,
    [RelationshipType] NVARCHAR(MAX) NULL,
    [FirstInteractionDate] NVARCHAR(MAX) NULL,
    [LastInteractionDate] NVARCHAR(MAX) NULL,
    [InteractionCount] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.BridgeLeadCampaign', N'U') IS NOT NULL DROP TABLE stg.[BridgeLeadCampaign];
CREATE TABLE stg.[BridgeLeadCampaign] (
    [LeadID] NVARCHAR(MAX) NULL,
    [CampaignID] NVARCHAR(MAX) NULL,
    [TouchpointDateTime] NVARCHAR(MAX) NULL,
    [TouchpointSequence] NVARCHAR(MAX) NULL,
    [AttributionType] NVARCHAR(MAX) NULL,
    [IsFirstTouch] NVARCHAR(MAX) NULL,
    [IsLastTouch] NVARCHAR(MAX) NULL,
    [IsPrimaryAttribution] NVARCHAR(MAX) NULL
);
GO
IF OBJECT_ID(N'stg.BridgeTransactionAgent', N'U') IS NOT NULL DROP TABLE stg.[BridgeTransactionAgent];
CREATE TABLE stg.[BridgeTransactionAgent] (
    [TransactionID] NVARCHAR(MAX) NULL,
    [AgentID] NVARCHAR(MAX) NULL,
    [TeamID] NVARCHAR(MAX) NULL,
    [AgentAllocationPercentage] NVARCHAR(MAX) NULL,
    [AgentCommissionAED] NVARCHAR(MAX) NULL,
    [AllocationRole] NVARCHAR(MAX) NULL
);
GO
