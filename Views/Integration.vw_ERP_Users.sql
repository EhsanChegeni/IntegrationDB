SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Users
-- Ù„Ø§ÛŒÙ‡Ù” Ø³ÙˆÛŒÛŒÚ† ERP (ÙØ¹Ù„Ø§Ù‹ Tadvin). Ø¨Ø±Ø§ÛŒ Ø±Ø§Ù‡Ú©Ø§Ø±Ø§Ù† ÙÙ‚Ø· Ø§ÛŒÙ† ÙˆÛŒÙˆ Ø¹ÙˆØ¶ Ù…ÛŒâ€ŒØ´ÙˆØ¯.
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Users]
AS
SELECT
    CAST(UserId AS BIGINT) AS UserId,
    CAST(FirstName AS NVARCHAR(100)) AS FirstName,
    CAST(LastName AS NVARCHAR(100)) AS LastName,
    CAST(CostCenterId AS INT) AS CostCenterId,
    CAST(BirthDate AS NVARCHAR(10)) AS BirthDate,
    CAST(ExitDate AS NVARCHAR(10)) AS ExitDate,
    CAST(SexId AS INT) AS SexId,
    CAST(SexName AS NVARCHAR(100)) AS SexName,
    CAST(JobId AS INT) AS JobId,
    CAST(JobName AS NVARCHAR(100)) AS JobName,
    CAST(CostCenterName AS NVARCHAR(200)) AS CostCenterName,
    CAST(IsActive AS BIT) AS IsActive
FROM [Tadvin].[vw_Users];

GO
