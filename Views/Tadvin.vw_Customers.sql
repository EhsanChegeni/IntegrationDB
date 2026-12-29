SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Customers
-- Ù…Ù†Ø¨Ø¹: TFMIS.dbo.SaleCustomer
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ ÙˆÛŒÙˆ Ø¯Ø± DB Ø­ÙØ¸ Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯:
--   CustomerId, CustomerName, CustomerDescription, IsActive
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù…ØµØ±Ùâ€ŒØ´Ø¯Ù‡ Ø¯Ø± Ø§ÙØ³Øª Section=2 (Ù‡Ù…Ø§Ù† Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù…ÙˆØ¬ÙˆØ¯ ÙˆÛŒÙˆ):
--   CustomerId   : Ú©Ù„ÛŒØ¯ Ù…Ø´ØªØ±ÛŒ (SaleHeder.Customer / SaleDetail.Customer)
--   CustomerName : Fdesc Ù…Ø´ØªØ±ÛŒ (CustomerName Ø¯Ø± Ú¯Ø±ÛŒØ¯Ù‡Ø§ Ùˆ Ø¨Ø±Ú¯Ù‡ Ú©Ø§Ø±)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Customers]
AS
SELECT
    CAST(c.IdCustomer AS INT) AS CustomerId,                  -- Ú©Ø¯ Ù…Ø´ØªØ±ÛŒ (Ù†Ø§Ù… Ù‚Ø¯ÛŒÙ…ÛŒ)
    CAST(c.Fdesc AS NVARCHAR(500)) AS CustomerName, -- Ù†Ø§Ù… Ù…Ø´ØªØ±ÛŒ
    CAST(c.Ldesc AS NVARCHAR(500)) AS CustomerDescription, -- ØªÙˆØ¶ÛŒØ­Ø§Øª
    CAST(ISNULL(c.Active, 0) AS BIT) AS IsActive              -- ÙØ¹Ø§Ù„ Ø§Ø³Øª ÛŒØ§ Ù†Ù‡
FROM TFMIS.dbo.SaleCustomer AS c;

GO
