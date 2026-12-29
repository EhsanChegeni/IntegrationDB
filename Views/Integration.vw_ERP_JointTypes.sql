SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_JointTypes
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_JointTypes]
AS
SELECT
    CAST(JointTypeId AS NVARCHAR(10)) AS JointTypeId,
    CAST(JointTypeName AS NVARCHAR(100)) AS JointTypeName
FROM [Tadvin].[vw_JointTypes];

GO
