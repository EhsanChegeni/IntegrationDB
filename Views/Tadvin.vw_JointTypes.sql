SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_JointTypes
-- منبع: TFMIS.dbo.ItemSubject1 (انواع اتصال / چسب)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_JointTypes]
AS
SELECT
    CAST(j.IdSubject1 AS NVARCHAR(10)) AS JointTypeId,        -- کد نوع اتصال
    CAST(j.Fdesc AS NVARCHAR(100)) AS JointTypeName           -- نام نوع اتصال
FROM TFMIS.dbo.ItemSubject1 AS j;

GO
