SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Orders
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ Ø­ÙØ¸ Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯ + Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù†Ù‡Ø§ÛŒÛŒ Ø§ÙØ³Øª Section=2
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Orders]
AS
SELECT
    CAST(OrderYear AS SMALLINT) AS OrderYear,
    CAST(CompanyId AS SMALLINT) AS CompanyId,
    CAST(DocumentType AS TINYINT) AS DocumentType,
    CAST(OrderNo AS INT) AS OrderNo,
    CAST(CustomerId AS INT) AS CustomerId,
    CAST(SectionId AS INT) AS SectionId,
    CAST(IssueDate AS NVARCHAR(10)) AS IssueDate,
    CAST(DocumentDate AS NVARCHAR(10)) AS DocumentDate,
    CAST(Store AS INT) AS Store,
    CAST(AdersIssu AS NVARCHAR(1000)) AS AdersIssu,
    CAST(Organ AS NVARCHAR(100)) AS Organ,
    CAST(OrganNo AS NVARCHAR(50)) AS OrganNo,
    CAST(BillNo AS NVARCHAR(20)) AS BillNo,
    CAST(VendorSite AS FLOAT) AS VendorSite,
    CAST(MaterialNo AS NVARCHAR(10)) AS MaterialNo
FROM [Tadvin].[vw_Orders];

GO
