SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_OrderItemSpecs
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_OrderItemSpecs]
AS
SELECT
    OrderYear, CompanyId, DocumentType, OrderNo, OrderRow, MouldNo,
    WidthSheet, LengthSheet, SurfaceSheet, JointTypeId
FROM [Tadvin].[vw_OrderItemSpecs];

GO
