SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Customers
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ Ø­ÙØ¸ Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯ + Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù†Ù‡Ø§ÛŒÛŒ Ø§ÙØ³Øª Section=2
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Customers]
AS
SELECT
    CAST(CustomerId AS INT) AS CustomerId,
    CAST(CustomerName AS NVARCHAR(500)) AS CustomerName,
    CAST(CustomerDescription AS NVARCHAR(500)) AS CustomerDescription,
    CAST(IsActive AS BIT) AS IsActive
FROM [Tadvin].[vw_Customers];

GO
