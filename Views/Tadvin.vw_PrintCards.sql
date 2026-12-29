SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_PrintCards
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.PlanPrintColor
-- ÙÙ‚Ø· Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù…ØµØ±Ùâ€ŒØ´Ø¯Ù‡ Ø¯Ø± Ø§ÙØ³Øª Section=2 (Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø±ØŒ OrderMt/Ú¯Ø±ÛŒØ¯Ù‡Ø§):
--   IdPrint, UpColor, DownColor, Varnished, Lithography, QalebSazi (Mould)ØŒ
--   Gold (Inlay)ØŒ uvØŒ CellophaneØŒ FittingBoxØŒ WindowichØŒ LocalUVØŒ LocalVarnishedØŒ
--   DiCutØŒ OutstandingDiCutØŒ UVPrintØŒ silver
-- FormCount ÙÙ‚Ø· Ø¯Ø± SELECT Ù‚Ø¯ÛŒÙ…ÛŒ Ø¨ÙˆØ¯ Ùˆ Ø¯Ø± Ù‡ÛŒÚ† ÙØ±Ù…/Ú¯Ø²Ø§Ø±Ø´/Ø´Ø±Ø·ÛŒ Ø®ÙˆØ§Ù†Ø¯Ù‡ Ù†Ù…ÛŒâ€ŒØ´ÙˆØ¯.
-- ============================================================
CREATE   VIEW [Tadvin].[vw_PrintCards]
AS
SELECT
    CAST(p.IdPrint AS NVARCHAR(50)) AS IdPrint, -- Ú©Ø¯ Ú©Ø§Ø±Øª Ú†Ø§Ù¾
    CAST(p.UpColor AS DECIMAL(18, 4)) AS UpColor,                       -- ØªØ¹Ø¯Ø§Ø¯ Ø±Ù†Ú¯ Ø±Ùˆ
    CAST(p.DownColor AS DECIMAL(18, 4)) AS DownColor,                   -- ØªØ¹Ø¯Ø§Ø¯ Ø±Ù†Ú¯ Ù¾Ø´Øª
    CAST(ISNULL(p.Varnished, 0) AS BIT) AS Varnished,                   -- ÙˆØ±Ù†ÛŒ
    CAST(ISNULL(p.Lithography, 0) AS BIT) AS Lithography,               -- Ù„ÛŒØªÙˆÚ¯Ø±Ø§ÙÛŒ
    CAST(ISNULL(p.Mould, 0) AS BIT) AS QalebSazi,                       -- Ù‚Ø§Ù„Ø¨â€ŒØ³Ø§Ø²ÛŒ
    CAST(ISNULL(p.Inlay, 0) AS BIT) AS Gold,                            -- Ø·Ù„Ø§Ú©ÙˆØ¨
    CAST(ISNULL(p.Uv, 0) AS BIT) AS uv,                                 -- ÛŒÙˆÙˆÛŒ
    CAST(ISNULL(p.Cellophane, 0) AS BIT) AS Cellophane,                 -- Ø³Ù„ÙÙˆÙ†
    CAST(ISNULL(p.FittingBox, 0) AS BIT) AS FittingBox,                 -- ÙÛŒØªÛŒÙ†Ú¯ Ø¨Ø§Ú©Ø³
    CAST(ISNULL(p.Windowich, 0) AS BIT) AS Windowich,                   -- Ù¾Ù†Ø¬Ø±Ù‡
    CAST(ISNULL(p.LocalUV, 0) AS BIT) AS LocalUV,                       -- ÛŒÙˆÙˆÛŒ Ù…ÙˆØ¶Ø¹ÛŒ
    CAST(ISNULL(p.LocalVarnished, 0) AS BIT) AS LocalVarnished,         -- ÙˆØ±Ù†ÛŒ Ù…ÙˆØ¶Ø¹ÛŒ
    CAST(ISNULL(p.DiCut, 0) AS BIT) AS DiCut,                           -- Ø¯Ø§ÛŒÚ©Ø§Øª
    CAST(ISNULL(p.OutstandingDiCut, 0) AS BIT) AS OutstandingDiCut,     -- Ø¯Ø§ÛŒÚ©Ø§Øª Ø¨Ø±Ø¬Ø³ØªÙ‡
    CAST(ISNULL(p.UVPrint, 0) AS BIT) AS UVPrint,                       -- ÛŒÙˆÙˆÛŒ Ù‡Ø§ÛŒØ¨Ø±ÛŒØ¯
    CAST(ISNULL(p.silver, 0) AS BIT) AS silver                          -- Ù†Ù‚Ø±Ù‡â€ŒÚ©ÙˆØ¨
FROM TFMIS.dbo.PlanPrintColor AS p;

GO
