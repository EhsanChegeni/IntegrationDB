SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Products
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Products]
AS
SELECT
    ProductId, ProductName, ProductDescription, MouldCode, ClicheCode, IsActive
FROM [Tadvin].[vw_Products];

GO
