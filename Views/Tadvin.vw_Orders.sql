SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Orders
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleHeder
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ ÙˆÛŒÙˆ Ø¯Ø± DB Ø­ÙØ¸ Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯:
--   OrderYear, CompanyId, DocumentType, OrderNo, CustomerId, SectionId, IssueDate, DocumentDate
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù…ØµØ±Ùâ€ŒØ´Ø¯Ù‡ Ø¯Ø± Ø§ÙØ³Øª Section=2 (Ù†Ø§Ù…â€ŒÙ‡Ø§ÛŒ ØªÚ©Ø±Ø§Ø±ÛŒ Ø¨Ø§ Ø³ØªÙˆÙ† Ù‚Ø¯ÛŒÙ…ÛŒ Ø§Ø¶Ø§ÙÙ‡ Ù†Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯):
--   StoreØŒ AdersIssuØŒ OrganØŒ OrganNoØŒ BillNoØŒ VendorSite (WeightOff)ØŒ MaterialNo (TimeIn)
-- (Ù†Ø§Ù…â€ŒÙ‡Ø§ÛŒ VendorSite/MaterialNo/AdersIssu Ù†Ø§Ù…â€ŒÙ‡Ø§ÛŒ Ù†Ù‡Ø§ÛŒÛŒ Sp_OffsetPrintOrder Ùˆ frmJobTicket Ù‡Ø³ØªÙ†Ø¯.)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Orders]
AS
SELECT
    CAST(h.SaleYear AS SMALLINT) AS OrderYear,            -- Ø³Ø§Ù„ Ù…Ø§Ù„ÛŒ (Ù†Ø§Ù… Ù‚Ø¯ÛŒÙ…ÛŒ)
    CAST(h.Compani AS SMALLINT) AS CompanyId,             -- Ú©Ø¯ Ø´Ø±Ú©Øª
    CAST(h.DocType AS TINYINT) AS DocumentType,           -- Ù†ÙˆØ¹ Ø³Ù†Ø¯
    CAST(h.DocNumber AS INT) AS OrderNo,                  -- Ø´Ù…Ø§Ø±Ù‡ Ø³Ù†Ø¯/Ø³ÙØ§Ø±Ø´ (Ù†Ø§Ù… Ù‚Ø¯ÛŒÙ…ÛŒ)
    CAST(h.Customer AS INT) AS CustomerId,                -- Ú©Ø¯ Ù…Ø´ØªØ±ÛŒ
    CAST(h.Section AS INT) AS SectionId,                  -- Ø¨Ø®Ø´ (2 = Ø§ÙØ³Øª)
    CAST(h.IssuDate AS NVARCHAR(10)) AS IssueDate, -- ØªØ§Ø±ÛŒØ® ØµØ¯ÙˆØ±/ØªØ­ÙˆÛŒÙ„
    CAST(h.DocDate AS NVARCHAR(10)) AS DocumentDate, -- ØªØ§Ø±ÛŒØ® Ø³Ù†Ø¯
    CAST(h.Store AS INT) AS Store,                        -- Ú©Ø¯ Ø§Ù†Ø¨Ø§Ø±
    CAST(h.AdersIssu AS NVARCHAR(1000)) AS AdersIssu, -- Ø¢Ø¯Ø±Ø³ ØµØ¯ÙˆØ±
    CAST(h.Organ AS NVARCHAR(100)) AS Organ, -- Ú©Ø¯/Ù†ÙˆØ¹ Ø³Ø§Ø²Ù…Ø§Ù†
    CAST(h.OrganNo AS NVARCHAR(50)) AS OrganNo, -- Ø´Ù…Ø§Ø±Ù‡ Ù…Ø¬ÙˆØ² Ø³Ø§Ø²Ù…Ø§Ù†
    CAST(h.BillNo AS NVARCHAR(20)) AS BillNo, -- Ø´Ù…Ø§Ø±Ù‡ Ø¨Ø§Ø±Ù†Ø§Ù…Ù‡/ØµÙˆØ±ØªØ­Ø³Ø§Ø¨
    CAST(h.WeightOff AS FLOAT) AS VendorSite,             -- ÙˆØ²Ù† (VendorSite Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø±)
    CAST(h.TimeIn AS NVARCHAR(10)) AS MaterialNo -- Ø²Ù…Ø§Ù† ÙˆØ±ÙˆØ¯ (MaterialNo Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø±)
FROM TFMIS.dbo.SaleHeder AS h;

GO
