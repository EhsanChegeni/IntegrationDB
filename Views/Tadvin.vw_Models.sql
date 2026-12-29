SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Models
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.Model
-- Ù…ØµØ±Ù: Ù…Ù‚Ø¯Ø§Ø± Fdesc Ø¯Ø± Sp_OffsetPrintOrder Ø¨Ø±Ø§ÛŒ Color1..Color5 Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø±
-- (frmJobTicket) Ùˆ Ø¯Ø± ÙˆÛŒÙˆÛŒ ScheduleInfoØ› IdModel Ú©Ù„ÛŒØ¯ JOIN Ø¨Ø§
-- SaleDetailCNSHeder.Color1..Color5 Ø§Ø³Øª.
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Models]
AS
SELECT
    CAST(m.IdModel AS SMALLINT) AS IdModel,   -- Ú©Ø¯ Ù…Ø¯Ù„/Ø±Ù†Ú¯
    CAST(m.Fdesc AS NVARCHAR(50)) AS Fdesc -- Ù†Ø§Ù… Ù…Ø¯Ù„/Ø±Ù†Ú¯
FROM TFMIS.dbo.Model AS m;

GO
