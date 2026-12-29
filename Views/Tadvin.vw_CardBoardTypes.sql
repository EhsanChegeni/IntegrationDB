SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_CardBoardTypes
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleCardboardType
-- Ù…ØµØ±Ù Ø¯Ø± Sp_OffsetPrintOrder (Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø± frmJobTicket):
--   IdCardBoardType = SaleDetailCNSHeder.CardBoardType
--   MoghvaMasrafi   = Fdesc (Ù†ÙˆØ¹ Ù…Ù‚ÙˆØ§ÛŒ Ù…ØµØ±ÙÛŒ)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_CardBoardTypes]
AS
SELECT
    CAST(t.IdCardBoardType AS TINYINT) AS IdCardBoardType,  -- Ú©Ø¯ Ù†ÙˆØ¹ Ù…Ù‚ÙˆØ§
    CAST(t.Fdesc AS NVARCHAR(50)) AS MoghvaMasrafi -- Ù…Ù‚ÙˆØ§ÛŒ Ù…ØµØ±ÙÛŒ
FROM TFMIS.dbo.SaleCardboardType AS t;

GO
