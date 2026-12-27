SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_OrderItems
-- منبع: TFMIS.dbo.SaleDetail (ردیف‌های اسناد فروش / سفارش‌ها)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_OrderItems]
AS
SELECT
    CAST(d.SaleYear AS SMALLINT) AS OrderYear,                -- سال مالی سند
    CAST(d.Compani AS SMALLINT) AS CompanyId,                 -- کد شرکت
    CAST(d.DocType AS TINYINT) AS DocumentType,               -- نوع سند
    CAST(d.DocNumber AS INT) AS OrderNo,                      -- شماره سند / سفارش
    CAST(d.DocRow AS INT) AS OrderRow,                        -- ردیف سند
    CAST(RTRIM(d.ItemNo) AS VARCHAR(20)) AS ProductId,               -- کد کالا
    CAST(d.Customer AS INT) AS CustomerId,                    -- کد مشتری
    CAST(d.Section AS INT) AS SectionId,                      -- بخش (سالن)
    CAST(d.TotalQty AS DECIMAL(18, 4)) AS Quantity,           -- مقدار کل
    CAST(d.AdaptQty AS DECIMAL(18, 4)) AS AdaptedQuantity,    -- مقدار تعدیل‌شده
    CAST(d.OrderNo AS INT) AS OrderReferenceNo                -- شماره سفارش مرجع (سند مرتبط)
FROM TFMIS.dbo.SaleDetail AS d;

GO
