SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_OrderItemSubject2
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleDetailSubject2
-- Ù…ØµØ±Ù Ø¯Ø± Ø§ÙØ³Øª Section=2 (Ø±ÙˆÛŒ SaleDetail.Subject2):
--   IdSubject2  : Ú©Ù„ÛŒØ¯ JOIN Ø¨Ø§ SaleDetail.Subject2
--   PackageType : Fdesc Ø¯Ø± Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø± frmJobTicket
-- ============================================================
CREATE   VIEW [Tadvin].[vw_OrderItemSubject2]
AS
SELECT
    CAST(s.IdSubject2 AS INT) AS IdSubject2,        -- Ú©Ø¯ Ù…ÙˆØ¶ÙˆØ¹ Û²
    CAST(s.Fdesc AS NVARCHAR(50)) AS PackageType -- Ù†ÙˆØ¹ Ø¨Ø³ØªÙ‡â€ŒØ¨Ù†Ø¯ÛŒ
FROM TFMIS.dbo.SaleDetailSubject2 AS s;

GO
