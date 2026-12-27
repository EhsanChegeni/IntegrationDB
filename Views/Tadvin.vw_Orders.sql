SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Orders
-- منبع: TFMIS.dbo.SaleHeder (سربرگ اسناد فروش / سفارش‌ها)
-- DocType = 62 : فاکتور فروش / سفارش
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Orders]
AS
SELECT
    CAST(h.SaleYear AS SMALLINT) AS OrderYear,                -- سال مالی سند
    CAST(h.Compani AS SMALLINT) AS CompanyId,                 -- کد شرکت
    CAST(h.DocType AS TINYINT) AS DocumentType,               -- نوع سند
    CAST(h.DocNumber AS INT) AS OrderNo,                      -- شماره سند / سفارش
    CAST(h.Customer AS INT) AS CustomerId,                    -- کد مشتری
    CAST(h.Section AS INT) AS SectionId,                      -- بخش (سالن)
    CAST(h.IssuDate AS NVARCHAR(10)) AS IssueDate,            -- تاریخ صدور
    CAST(h.DocDate AS NVARCHAR(10)) AS DocumentDate           -- تاریخ سند
FROM TFMIS.dbo.SaleHeder AS h;

GO
