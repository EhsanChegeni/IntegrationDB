SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_OrderItemSubject2
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_OrderItemSubject2]
AS
SELECT
    CAST(IdSubject2 AS INT) AS IdSubject2,
    CAST(PackageType AS NVARCHAR(50)) AS PackageType
FROM [Tadvin].[vw_OrderItemSubject2];

GO
