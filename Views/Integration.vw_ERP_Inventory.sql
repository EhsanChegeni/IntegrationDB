SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Inventory
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Inventory]
AS
SELECT
    InventoryYear, CompanyId, StoreId, DocumentType, DocumentNo, DocumentRow,
    DocumentDate, OrderNo, ProductId, Quantity
FROM [Tadvin].[vw_Inventory];

GO
