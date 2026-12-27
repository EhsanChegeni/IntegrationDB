SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Users
-- لایهٔ سوییچ ERP (فعلاً Tadvin). برای راهکاران فقط این ویو عوض می‌شود.
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Users]
AS
SELECT
    UserId, FirstName, LastName, CostCenterId, BirthDate, ExitDate,
    SexId, SexName, JobId, JobName, CostCenterName, IsActive
FROM [Tadvin].[vw_Users];

GO
