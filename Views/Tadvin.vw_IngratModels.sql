SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_IngratModels
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleIngratModel
-- Ù…ØµØ±Ù Ø¯Ø± Sp_OffsetPrintOrder (Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø± frmJobTicket):
--   IdIngratModel = SaleDetailCNSHeder.WindowPatchCount
--   Chapkhane     = FDesc (Ø´Ø±Ø­ Ú†Ø§Ù¾Ø®Ø§Ù†Ù‡/Ø§Ù…Ø§Ù†ÛŒ)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_IngratModels]
AS
SELECT
    CAST(m.IdIngratModel AS NVARCHAR(10)) AS IdIngratModel, -- Ú©Ø¯ Ù…Ø¯Ù„ ØªØ±Ú©ÛŒØ¨/Ú†Ø§Ù¾
    CAST(m.FDesc AS NVARCHAR(60)) AS Chapkhane -- Ù†Ø§Ù… Ú†Ø§Ù¾Ø®Ø§Ù†Ù‡
FROM TFMIS.dbo.SaleIngratModel AS m;

GO
