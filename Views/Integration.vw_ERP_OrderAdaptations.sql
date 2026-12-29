SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_OrderAdaptations
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_OrderAdaptations]
AS
SELECT
    CAST(SaleYear AS SMALLINT) AS SaleYear,
    CAST(OrderNo AS INT) AS OrderNo,
    CAST(RqstRow AS INT) AS RqstRow,
    CAST(ItemNo AS VARCHAR(20)) AS ItemNo,
    CAST(AdaptQty AS DECIMAL(18, 4)) AS AdaptQty
FROM [Tadvin].[vw_OrderAdaptations];

GO
