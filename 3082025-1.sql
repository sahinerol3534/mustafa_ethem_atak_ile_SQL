SELECT
    P.Name AS URUN_ADI,
    PC.Name AS KATEGORI,
    PSC.Name AS ALT_KATEGORI,
    PM.Name AS MODEL,
    P.Size AS BOYUT,
    P.SizeUnitMeasureCode AS OLCU_BIRIMI,
    P.Weight AS AGIRLIK,
    P.WeightUnitMeasureCode AS AGIRLIK_BIRIMI,
    P.ListPrice AS LISTE_FIYATI,
    SOH.SalesOrderNumber AS SIPARIS_NO,
    SOH.OrderDate AS SIPARIS_TARIHI,
    CASE
        WHEN C.StoreID IS NULL 
            THEN LTRIM(RTRIM(PER.FirstName + ' ' + ISNULL(PER.MiddleName,'') + ' ' + PER.LastName))
        ELSE SS.Name
    END AS MUSTERI,
    CASE 
        WHEN C.StoreID IS NULL AND C.PersonID IS NULL THEN '***'
        ELSE CASE
                WHEN C.StoreID IS NULL THEN 'PERSON' 
                ELSE 'STORE'
         END  
    END AS MUSTERI_TIPI,
    A.City AS SEHIR,
    PSP.Name AS EYALET,
    CR.Name AS ULKE,
    SST.Name AS BOLGE,
    CASE
        WHEN SPER.PersonType = 'SP' 
            THEN (SPER.FirstName + ' ' + ISNULL(SPER.MiddleName,'') + ' ' + SPER.LastName)
    END SATIS_PER_ADISOYADI,
    CASE
        WHEN SPER.PersonType = 'SP' 
            THEN EMP.JobTitle
    END SATIS_PER_UNVANI,
    CASE
        WHEN SPER.PersonType = 'SP' 
            THEN PPHON.PhoneNumber
    END SATIS_PER_TELNO,
    CASE
        WHEN SPER.PersonType = 'SP' 
            THEN PEMAIL.EmailAddress
    END SATIS_PER_EMAIL,
    SM.Name KARGOLAMA,
    SOH.ShipDate KARGOLAMA_TARIHI
FROM [AdventureWorks2022].Production.Product AS P
	
    INNER JOIN [AdventureWorks2022].Production.ProductSubcategory AS PSC 
        ON PSC.ProductSubcategoryID = P.ProductSubcategoryID

    INNER JOIN [AdventureWorks2022].Production.ProductCategory AS PC 
        ON PC.ProductCategoryID = PSC.ProductCategoryID

    INNER JOIN [AdventureWorks2022].Production.ProductModel AS PM
        ON PM.ProductModelID = P.ProductModelID

    LEFT JOIN [AdventureWorks2022].Sales.SalesOrderDetail AS SOD
        ON SOD.ProductID = P.ProductID

    LEFT JOIN [AdventureWorks2022].Sales.SalesOrderHeader AS SOH
        ON SOH.SalesOrderID = SOD.SalesOrderID

    LEFT JOIN [AdventureWorks2022].Sales.Customer AS C 
        ON C.CustomerID = SOH.CustomerID
	
    LEFT JOIN [AdventureWorks2022].Person.Person AS PER
        ON PER.BusinessEntityID = C.PersonID

    LEFT JOIN [AdventureWorks2022].Sales.Store AS SS
        ON SS.BusinessEntityID = C.StoreID

    LEFT JOIN [AdventureWorks2022].Person.BusinessEntityAddress AS BEA
        ON BEA.BusinessEntityID = C.PersonID OR BEA.BusinessEntityID =C.StoreID
    
    LEFT JOIN [AdventureWorks2022].Person.Address AS A
        ON A.AddressID = BEA.AddressID
	
    LEFT JOIN [AdventureWorks2022].Person.StateProvince AS PSP
        ON PSP.StateProvinceID = A.StateProvinceID

    LEFT JOIN [AdventureWorks2022].Person.CountryRegion AS CR
        ON CR.CountryRegionCode = PSP.CountryRegionCode

    LEFT JOIN [AdventureWorks2022].Sales.SalesTerritory AS SST
        ON SST.TerritoryID = C.TerritoryID

    LEFT JOIN [AdventureWorks2022].HumanResources.Employee AS EMP
        ON EMP.BusinessEntityID = SOH.SalesPersonID

     LEFT JOIN [AdventureWorks2022].Sales.SalesPerson AS SSP
        ON SSP.BusinessEntityID = EMP.BusinessEntityID

    LEFT JOIN [AdventureWorks2022].Person.Person AS SPER
        ON SPER.BusinessEntityID = SSP.BusinessEntityID

    LEFT JOIN [AdventureWorks2022].Person.PersonPhone AS PPHON
        ON PPHON.BusinessEntityID = PER.BusinessEntityID

    LEFT JOIN [AdventureWorks2022].Person.EmailAddress AS PEMAIL
        ON PEMAIL.BusinessEntityID = PER.BusinessEntityID

    LEFT JOIN [AdventureWorks2022].[Purchasing].[ShipMethod] AS SM
        ON SM.ShipMethodID = SOH.ShipMethodID

ORDER BY P.Name

    
    
