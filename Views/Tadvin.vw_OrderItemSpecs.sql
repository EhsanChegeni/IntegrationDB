SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_OrderItemSpecs
-- منبع: TFMIS.dbo.SaleDetailCNSHeder (مشخصات فنی ردیف سند: قالب، ابعاد ورق، اتصال)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_OrderItemSpecs]
AS
SELECT
    CAST(s.SaleYear AS SMALLINT) AS OrderYear,                -- سال مالی سند
    CAST(s.Compani AS SMALLINT) AS CompanyId,                 -- کد شرکت
    CAST(s.DocType AS TINYINT) AS DocumentType,               -- نوع سند
    CAST(s.DocNumber AS INT) AS OrderNo,                      -- شماره سند / سفارش
    CAST(s.DocRow AS INT) AS OrderRow,                        -- ردیف سند
    CAST(s.MouldNo AS INT) AS MouldNo,                        -- تعداد قالب (ضریب)
    CAST(s.WidthSheet AS FLOAT) AS WidthSheet,                -- عرض ورق
    CAST(s.LengthSheet AS FLOAT) AS LengthSheet,              -- طول ورق
    CAST(s.SurfaceSheet AS DECIMAL(18, 4)) AS SurfaceSheet,   -- سطح ورق
    CAST(s.JointType AS NVARCHAR(10)) AS JointTypeId          -- کد نوع اتصال
FROM TFMIS.dbo.SaleDetailCNSHeder AS s;

GO
