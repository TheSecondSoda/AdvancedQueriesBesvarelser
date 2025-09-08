CREATE OR ALTER VIEW get_menu AS
    SELECT
        P.Name AS 'Pizza Name',
        S.Name AS 'Size',
        CT.Name AS 'Crust'
    FROM
        Pizza P
    LEFT JOIN CrustType CT ON P.CrustTypeId = CT.CrustTypeId
    LEFT JOIN Size S ON P.SizeId = S.SizeId