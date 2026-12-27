SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Integration.vw_ERP_Labels
-- ============================================================
CREATE   VIEW [Integration].[vw_ERP_Labels]
AS
SELECT
    LabelId, OrderNo, OrderRow, PackageQty, PalletQty, LabelQty, SectionId, SavedDate, IsRevoked
FROM [Tadvin].[vw_Labels];

GO
