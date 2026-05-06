SELECT
    O.OrderID,
    O.OrderDate,
    O.CustomerID,
    O.EmployeeID,
    O.StoreID,
    O.StatusCD,
    O.StatusDesc,
    COUNT(DISTINCT O.OrderID)        AS OrderCount,
    SUM(OI.Quantity * OI.UnitPrice)  AS Revenue,
    MAX(O.Updated_at)                AS last_updated
FROM
    {{ ref('orders_stg') }} O
LEFT JOIN
    {{ ref('orderitems_stg') }} OI ON O.OrderID = OI.OrderID
GROUP BY
    O.OrderID,
    O.OrderDate,
    O.CustomerID,
    O.EmployeeID,
    O.StoreID,
    O.StatusCD,
    O.StatusDesc