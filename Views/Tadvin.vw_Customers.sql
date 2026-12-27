SET QUOTED_IDENTIFIER OFF
GO
SET ANSI_NULLS ON
GO
-- ============================================================
-- IntegrationDB :: Tadvin.vw_Customers
-- منبع: TFMIS.dbo.SaleCustomer (مشتریان)
-- ============================================================
CREATE   VIEW [Tadvin].[vw_Customers]
AS
SELECT
    CAST(c.IdCustomer AS INT) AS CustomerId,                  -- کد مشتری
    CAST(c.Fdesc AS NVARCHAR(500)) AS CustomerName,           -- نام مشتری
    CAST(c.Ldesc AS NVARCHAR(500)) AS CustomerDescription,    -- توضیحات
    CAST(ISNULL(c.Active, 0) AS BIT) AS IsActive              -- فعال است یا نه
FROM TFMIS.dbo.SaleCustomer AS c;

GO
