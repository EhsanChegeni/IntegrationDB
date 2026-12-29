SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_IngratModels
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_IngratModels]
AS
SELECT
    CAST(IdIngratModel AS NVARCHAR(10)) AS IdIngratModel,
    CAST(Chapkhane AS NVARCHAR(60)) AS Chapkhane
FROM [Tadvin].[vw_IngratModels];

GO
