SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_OrderItemSpecs
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleDetailCNSHeder
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ ÙˆÛŒÙˆ Ø¯Ø± DB Ø­ÙØ¸ Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯:
--   OrderYear, CompanyId, DocumentType, OrderNo, OrderRow, MouldNo, WidthSheet,
--   LengthSheet, SurfaceSheet, JointTypeId
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù…ØµØ±Ùâ€ŒØ´Ø¯Ù‡ Ø¯Ø± Ø§ÙØ³Øª Section=2 (Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø±ØŒ Ø§Ù†ØªØ®Ø§Ø¨â€ŒÙ‡Ø§ØŒ Ø´Ø±Ø· Ø¸Ø±ÙÛŒØªØŒ Ú¯Ø±ÛŒØ¯Ù‡Ø§):
--   Ú©Ù„ÛŒØ¯Ù‡Ø§: Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ (OrderYear, CompanyId, DocumentType, OrderNo, OrderRow)
--   Ø§ØªØµØ§Ù„â€ŒÙ‡Ø§: IdPrintØŒ JointTypeId (JointType)ØŒ IngratTypeØŒ WindowPatchCountØŒ CardBoardTypeØŒ
--             Color1..Color5 (Ú©Ø¯ Ù…Ø¯Ù„ Ø±Ù†Ú¯Ø› Ø§ØªØµØ§Ù„ Ø¨Ù‡ vw_Models)
--   Ù…Ù‚Ø§Ø¯ÛŒØ± Ù†Ù‡Ø§ÛŒÛŒ: ColorQtyØŒ BargQty (Height)ØŒ BottomDoorSizeØŒ HeightLineSizeØŒ EdgesheetØŒ
--                 ingratFactØŒ NesbatBoresh (ColorPrice)ØŒ TirajMachine (SurfaceType)ØŒ
--                 MouldNoMakus (Vent)ØŒ PackageQtyØŒ PaletQtyØŒ MouldNoØŒ WidthSheetØŒ LengthSheet
-- ============================================================
CREATE   VIEW [Tadvin].[vw_OrderItemSpecs]
AS
SELECT
    CAST(s.SaleYear AS SMALLINT) AS OrderYear,                -- Ø³Ø§Ù„ Ù…Ø§Ù„ÛŒ (Ù†Ø§Ù… Ù‚Ø¯ÛŒÙ…ÛŒ)
    CAST(s.Compani AS SMALLINT) AS CompanyId,                 -- Ú©Ø¯ Ø´Ø±Ú©Øª
    CAST(s.DocType AS TINYINT) AS DocumentType,               -- Ù†ÙˆØ¹ Ø³Ù†Ø¯
    CAST(s.DocNumber AS INT) AS OrderNo,                      -- Ø´Ù…Ø§Ø±Ù‡ Ø³Ù†Ø¯/Ø³ÙØ§Ø±Ø´
    CAST(s.DocRow AS INT) AS OrderRow,                        -- Ø±Ø¯ÛŒÙ Ø³Ù†Ø¯
    CAST(s.MouldNo AS DECIMAL(18, 4)) AS MouldNo,             -- Ù…ÙˆÙ†ØªØ§Ú˜/ØªØ¹Ø¯Ø§Ø¯ Ù‚Ø§Ù„Ø¨
    CAST(s.WidthSheet AS FLOAT) AS WidthSheet,                -- Ø¹Ø±Ø¶ ÙˆØ±Ù‚
    CAST(s.LengthSheet AS FLOAT) AS LengthSheet,              -- Ø·ÙˆÙ„ ÙˆØ±Ù‚
    CAST(s.SurfaceSheet AS DECIMAL(18, 4)) AS SurfaceSheet,   -- Ø³Ø·Ø­ ÙˆØ±Ù‚ (Ù†Ø§Ù… Ù‚Ø¯ÛŒÙ…ÛŒ)
    CAST(s.JointType AS NVARCHAR(10)) AS JointTypeId, -- Ú©Ø¯ Ù†ÙˆØ¹ Ø§ØªØµØ§Ù„
    CAST(s.IdPrint AS NVARCHAR(50)) AS IdPrint, -- Ú©Ø§Ø±Øª Ú†Ø§Ù¾ (OrderMt/wizard)
    CAST(s.IngratType AS NVARCHAR(100)) AS IngratType, -- Ú©Ø¯ Ù†ÙˆØ¹ ØªØ±Ú©ÛŒØ¨/ÙˆØ±Ù‚ (Ø¨Ù‡ vw_IngratTypes)
    CAST(s.WindowPatchCount AS INT) AS WindowPatchCount,      -- Ú©Ø¯ Ú†Ø§Ù¾Ø®Ø§Ù†Ù‡ (Ø¨Ù‡ vw_IngratModels)
    CAST(s.CardBoardType AS TINYINT) AS CardBoardType,        -- Ú©Ø¯ Ù†ÙˆØ¹ Ù…Ù‚ÙˆØ§ (Ø¨Ù‡ vw_CardBoardTypes)
    CAST(s.Color1 AS NVARCHAR(50)) AS Color1, -- Ú©Ø¯ Ø±Ù†Ú¯ Û± (Ø¨Ù‡ vw_Models)
    CAST(s.Color2 AS NVARCHAR(50)) AS Color2, -- Ú©Ø¯ Ø±Ù†Ú¯ Û²
    CAST(s.Color3 AS NVARCHAR(50)) AS Color3, -- Ú©Ø¯ Ø±Ù†Ú¯ Û³
    CAST(s.Color4 AS NVARCHAR(50)) AS Color4, -- Ú©Ø¯ Ø±Ù†Ú¯ Û´
    CAST(s.Color5 AS NVARCHAR(50)) AS Color5, -- Ú©Ø¯ Ø±Ù†Ú¯ Ûµ
    CAST((CASE WHEN LEN(s.Color1) > 0 THEN 1 ELSE 0 END) +
         (CASE WHEN LEN(s.Color2) > 0 THEN 1 ELSE 0 END) +
         (CASE WHEN LEN(s.Color3) > 0 THEN 1 ELSE 0 END) +
         (CASE WHEN LEN(s.Color4) > 0 THEN 1 ELSE 0 END) +
         (CASE WHEN LEN(s.Color5) > 0 THEN 1 ELSE 0 END) +
         (CASE WHEN LEN(s.Color6) > 0 THEN 1 ELSE 0 END) AS INT) AS ColorQty, -- ØªØ¹Ø¯Ø§Ø¯ Ø±Ù†Ú¯
    CAST(s.Height AS DECIMAL(18, 4)) AS BargQty,              -- Ø§Ø±ØªÙØ§Ø¹/ØªØ¹Ø¯Ø§Ø¯ Ø¨Ø±Ú¯
    CAST(ISNULL(s.BottomDoorSize, 0) AS DECIMAL(18, 4)) AS BottomDoorSize, -- Ø¯Ø±Ø¨ Ù¾Ø§ÛŒÛŒÙ†
    CAST(ISNULL(s.HeightLineSize, 0) AS DECIMAL(18, 4)) AS HeightLineSize, -- Ø®Ø· Ø§Ø±ØªÙØ§Ø¹
    CAST(ISNULL(s.Edgesheet, 0) AS DECIMAL(18, 4)) AS Edgesheet,           -- Ù„Ø¨Ù‡ ÙˆØ±Ù‚
    CAST(ISNULL(s.ingratFact, 0) AS DECIMAL(18, 4)) AS ingratFact,         -- Ø¶Ø±ÛŒØ¨ ØªØ±Ú©ÛŒØ¨
    CAST(s.ColorPrice AS DECIMAL(18, 4)) AS NesbatBoresh,     -- Ù†Ø³Ø¨Øª Ø¨Ø±Ø´
    CAST(s.SurfaceType AS DECIMAL(18, 4)) AS TirajMachine,    -- ØªÛŒØ±Ø§Ú˜ Ù…Ø§Ø´ÛŒÙ†
    CAST(s.Vent AS SMALLINT) AS MouldNoMakus,                 -- ØªØ¹Ø¯Ø§Ø¯ Ø¯Ù‡Ø§Ù†Ù‡/ÙˆÙ†ØªÛŒÙ„
    CAST(s.PackageQty AS DECIMAL(18, 4)) AS PackageQty,       -- ØªØ¹Ø¯Ø§Ø¯ Ø¯Ø± Ø¨Ø³ØªÙ‡
    CAST(s.PaletQty AS DECIMAL(18, 4)) AS PaletQty            -- ØªØ¹Ø¯Ø§Ø¯ Ø¯Ø± Ù¾Ø§Ù„Øª
FROM TFMIS.dbo.SaleDetailCNSHeder AS s;

GO
