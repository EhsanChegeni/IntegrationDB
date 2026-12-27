SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_OrderItems
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_OrderItems]
AS
SELECT
    OrderYear, CompanyId, DocumentType, OrderNo, OrderRow, ProductId,
    CustomerId, SectionId, Quantity, AdaptedQuantity, OrderReferenceNo
FROM [Tadvin].[vw_OrderItems];

GO
