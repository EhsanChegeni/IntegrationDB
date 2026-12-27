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
    JointTypeId, JointTypeName
FROM [Tadvin].[vw_JointTypes];

GO
