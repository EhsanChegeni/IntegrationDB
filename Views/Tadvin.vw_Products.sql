SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Products
-- منبع: TFMIS.dbo.ItemNo (کالاها / محصولات)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Products]
AS
SELECT
    CAST(RTRIM(p.IdItemNo) AS VARCHAR(20)) AS ProductId,             -- کد کالا
    CAST(p.Fdesc AS NVARCHAR(200)) AS ProductName,            -- نام کالا
    CAST(p.Ldesc AS NVARCHAR(1000)) AS ProductDescription,    -- توضیحات کالا
    CAST(p.OrderDot AS NVARCHAR(100)) AS MouldCode,           -- کد قالب
    CAST(p.PrimeryCod AS NVARCHAR(20)) AS ClicheCode,         -- کد کلیشه
    CAST(ISNULL(p.Active, 0) AS BIT) AS IsActive              -- فعال است یا نه
FROM TFMIS.dbo.ItemNo AS p;

GO
