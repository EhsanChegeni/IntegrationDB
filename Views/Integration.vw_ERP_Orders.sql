SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Orders
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Orders]
AS
SELECT
    OrderYear, CompanyId, DocumentType, OrderNo, CustomerId, SectionId, IssueDate, DocumentDate
FROM [Tadvin].[vw_Orders];

GO
