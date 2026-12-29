SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_OrderItemSubject1
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleDetailSubject1
-- Ù…ØµØ±Ù Ø¯Ø± Ø§ÙØ³Øª Section=2 (Ø±ÙˆÛŒ SaleDetail.Subject1):
--   IdSubject1  : Ú©Ù„ÛŒØ¯ JOIN Ø¨Ø§ SaleDetail.Subject1
--   MoghvaBrand : Fdesc (Ù†Ø§Ù… Ù†Ù‡Ø§ÛŒÛŒ Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø± frmJobTicketØ› Ø³ØªÙˆÙ† Fdesc ÙÙ‚Ø· ÛŒÚ© Ø¨Ø§Ø± Ù…ÛŒâ€ŒØ¢ÛŒØ¯)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_OrderItemSubject1]
AS
SELECT
    CAST(s.IdSubject1 AS INT) AS IdSubject1,           -- Ú©Ø¯ Ù…ÙˆØ¶ÙˆØ¹ Û±
    CAST(s.Fdesc AS NVARCHAR(40)) AS MoghvaBrand -- Ø¨Ø±Ù†Ø¯ ÙˆØ±Ù‚/Ù…Ù‚ÙˆØ§
FROM TFMIS.dbo.SaleDetailSubject1 AS s;

GO
