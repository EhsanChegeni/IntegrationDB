SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_IngratTypes
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_IngratTypes]
AS
SELECT
    CAST(IdIngrat AS NVARCHAR(100)) AS IdIngrat,
    CAST(Geramaj AS INT) AS Geramaj
FROM [Tadvin].[vw_IngratTypes];

GO
