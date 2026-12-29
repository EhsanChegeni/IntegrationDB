SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_OrderItems
-- Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù‚Ø¯ÛŒÙ…ÛŒ Ø­ÙØ¸ Ø´Ø¯Ù‡â€ŒØ§Ù†Ø¯ + Ø³ØªÙˆÙ†â€ŒÙ‡Ø§ÛŒ Ù†Ù‡Ø§ÛŒÛŒ Ø§ÙØ³Øª Section=2
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_OrderItems]
AS
SELECT
    CAST(OrderYear AS SMALLINT) AS OrderYear,
    CAST(CompanyId AS SMALLINT) AS CompanyId,
    CAST(DocumentType AS TINYINT) AS DocumentType,
    CAST(OrderNo AS INT) AS OrderNo,
    CAST(OrderRow AS INT) AS OrderRow,
    CAST(ProductId AS VARCHAR(20)) AS ProductId,
    CAST(CustomerId AS INT) AS CustomerId,
    CAST(SectionId AS INT) AS SectionId,
    CAST(Quantity AS DECIMAL(18, 4)) AS Quantity,
    CAST(AdaptedQuantity AS DECIMAL(18, 4)) AS AdaptedQuantity,
    CAST(OrderReferenceNo AS INT) AS OrderReferenceNo,
    CAST(Store AS INT) AS Store,
    CAST(DocDate AS NVARCHAR(10)) AS DocDate,
    CAST(RqstNo AS INT) AS RqstNo,
    CAST(UnitPrice AS DECIMAL(18, 4)) AS UnitPrice,
    CAST(Subject1 AS INT) AS Subject1,
    CAST(Subject2 AS INT) AS Subject2
FROM [Tadvin].[vw_OrderItems];

GO
