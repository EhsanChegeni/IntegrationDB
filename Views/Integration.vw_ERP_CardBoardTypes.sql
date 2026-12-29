SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_CardBoardTypes
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_CardBoardTypes]
AS
SELECT
    CAST(IdCardBoardType AS TINYINT) AS IdCardBoardType,
    CAST(MoghvaMasrafi AS NVARCHAR(50)) AS MoghvaMasrafi
FROM [Tadvin].[vw_CardBoardTypes];

GO
