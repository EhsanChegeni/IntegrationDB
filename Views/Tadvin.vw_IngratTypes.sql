SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_IngratTypes
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.PrdIngratType
-- Ù…ØµØ±Ù Ø¯Ø± Ø§ÙØ³Øª Section=2:
--   IdIngrat : Ú©Ù„ÛŒØ¯ Ø§ØªØµØ§Ù„ (SaleDetailCNSHeder.IngratType)
--   Geramaj  : Ù…Ù‚Ø¯Ø§Ø± LayerType (Ù†Ø§Ù… Ù†Ù‡Ø§ÛŒÛŒ Ø¯Ø± Sp_OffsetPrintOrder Ùˆ frmJobTicket)
-- FdescØŒ LdescØŒ EXterLayerØŒ InterLayerØŒ FloatType Ùˆ IngratModel Ø¯Ø± Ú©Ø¯/ÙØ±Ù…/ÙÛŒÙ„ØªØ±/Ú¯Ø²Ø§Ø±Ø´ Ø§ÙØ³Øª Ù…ØµØ±ÙÛŒ Ù†Ø¯Ø§Ø±Ù†Ø¯.
-- ============================================================
CREATE   VIEW [Tadvin].[vw_IngratTypes]
AS
SELECT
    CAST(t.IdIngrat AS NVARCHAR(100)) AS IdIngrat, -- Ú©Ø¯ Ù†ÙˆØ¹ ØªØ±Ú©ÛŒØ¨/ÙˆØ±Ù‚
    CAST(t.LayerType AS INT) AS Geramaj             -- Ú¯Ø±Ù…Ø§Ú˜ ÙˆØ±Ù‚
FROM TFMIS.dbo.PrdIngratType AS t;

GO
