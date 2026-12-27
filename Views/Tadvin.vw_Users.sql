SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Users
-- منبع: TFMIS.dbo.PayPersonel + PaySex + PayJobType + Center
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Users]
AS
SELECT
    CAST(p.IDPersonel AS BIGINT) AS UserId,          -- کد پرسنلی
    CAST(p.Name AS NVARCHAR(100)) AS FirstName,      -- نام
    CAST(p.Family AS NVARCHAR(100)) AS LastName,     -- نام خانوادگی
    CAST(p.IDCostCenter AS INT) AS CostCenterId,     -- کد مرکز هزینه
    CAST(p.BirthDate AS NVARCHAR(10)) AS BirthDate,  -- تاریخ تولد
    CAST(p.eworkdate AS NVARCHAR(10)) AS ExitDate,   -- تاریخ خروج از سازمان
    CAST(p.IDSex AS INT) AS SexId,                   -- کد جنسیت
    CAST(s.FDesc AS NVARCHAR(100)) AS SexName,       -- نام جنسیت
    CAST(f.IDJobType AS INT) AS JobId,               -- کد شغل
    CAST(f.FDesc AS NVARCHAR(100)) AS JobName,       -- نام شغل
    CAST(c.FDesc AS NVARCHAR(200)) AS CostCenterName,-- نام مرکز هزینه
    CAST(CASE WHEN p.eworkdate IS NULL THEN 1 ELSE 0 END AS BIT) AS IsActive -- فعال است یا نه
FROM TFMIS.dbo.PayPersonel AS p
LEFT JOIN TFMIS.dbo.PaySex AS s
    ON p.IDSex = s.IDSex
LEFT JOIN TFMIS.dbo.PayJobType AS f
    ON p.IDJobType = f.IDJobType
LEFT JOIN TFMIS.dbo.Center AS c
    ON p.IDCostCenter = c.IDCenter;

GO
