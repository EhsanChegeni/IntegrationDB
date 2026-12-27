SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Customers
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Customers]
AS
SELECT
    CustomerId, CustomerName, CustomerDescription, IsActive
FROM [Tadvin].[vw_Customers];

GO
