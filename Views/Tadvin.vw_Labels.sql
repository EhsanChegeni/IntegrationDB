SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Labels
-- منبع: TFMIS.dbo.LabelHeader (سربرگ لیبل‌های بسته‌بندی)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Labels]
AS
SELECT
    CAST(l.LabelID AS INT) AS LabelId,                        -- کد لیبل
    CAST(l.OrderNO AS INT) AS OrderNo,                        -- شماره سفارش / سند
    CAST(l.OrderRow AS INT) AS OrderRow,                      -- ردیف سند
    CAST(l.PackageQty AS INT) AS PackageQty,                  -- تعداد بسته
    CAST(l.PaletQty AS INT) AS PalletQty,                     -- تعداد پالت
    CAST(l.LabelQty AS INT) AS LabelQty,                      -- تعداد لیبل
    CAST(l.Section AS INT) AS SectionId,                      -- بخش (سالن)
    CAST(l.SavedDate AS DATE) AS SavedDate,                   -- تاریخ ثبت
    CAST(ISNULL(l.[Revoke], 0) AS BIT) AS IsRevoked             -- ابطال شده یا نه
FROM TFMIS.dbo.LabelHeader AS l;

GO
