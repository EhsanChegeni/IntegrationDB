SET QUOTED_IDENTIFIER ON
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_OrderAdaptations
-- منبع: TFMIS.dbo.SaleDetail (DocType = 63)
-- معادل TFV_Offset_OrdersAdapt برای افست Section=2.
-- فقط ستون‌های مصرف‌شده (اتصال و محاسبات گریدها/ظرفیت):
--   SaleYear, OrderNo (RqstNo سند تعدیل)، RqstRow، ItemNo، AdaptQty
-- DocNumber/DocDate/Customer در ویوی قدیمی SELECT شده بودند ولی در هیچ مصرف‌کننده‌ای خوانده نمی‌شوند.
-- ============================================================
CREATE   VIEW [Tadvin].[vw_OrderAdaptations]
AS
SELECT
    CAST(d.SaleYear AS SMALLINT) AS SaleYear,       -- سال مالی
    CAST(d.RqstNo AS INT) AS OrderNo,               -- شماره سفارش مرجع (RqstNo)
    CAST(MAX(d.RqstRow) AS INT) AS RqstRow,         -- ردیف سفارش مرجع
    CAST(RTRIM(d.ItemNo) AS VARCHAR(20)) COLLATE DATABASE_DEFAULT AS ItemNo, -- کد کالا
    CAST(SUM(d.TotalQty) AS DECIMAL(18, 4)) AS AdaptQty -- مجموع مقدار تعدیل
FROM TFMIS.dbo.SaleDetail AS d
WHERE d.DocType = 63
  AND d.SaleYear >= 1400
  AND d.Store IN (6, 7)
  AND d.Section = 2
GROUP BY d.SaleYear, d.RqstNo, d.ItemNo;
GO
