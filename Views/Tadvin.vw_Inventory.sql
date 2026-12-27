SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Inventory
-- منبع: TFMIS.dbo.InvDetail (ردیف‌های اسناد انبار)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Inventory]
AS
SELECT
    CAST(v.InvYear AS SMALLINT) AS InventoryYear,             -- سال مالی سند انبار
    CAST(v.Compani AS SMALLINT) AS CompanyId,                 -- کد شرکت
    CAST(v.Store AS INT) AS StoreId,                          -- کد انبار
    CAST(v.DocType AS TINYINT) AS DocumentType,               -- نوع سند انبار
    CAST(v.DocNumber AS INT) AS DocumentNo,                   -- شماره سند انبار
    CAST(v.DocRow AS INT) AS DocumentRow,                     -- ردیف سند انبار
    CAST(v.DocDate AS NVARCHAR(10)) AS DocumentDate,          -- تاریخ سند
    CAST(v.OrderNo AS INT) AS OrderNo,                        -- شماره سفارش
    CAST(RTRIM(v.ItemNo) AS VARCHAR(20)) AS ProductId,               -- کد کالا
    CAST(v.TotalQty AS DECIMAL(18, 4)) AS Quantity            -- مقدار
FROM TFMIS.dbo.InvDetail AS v;

GO
