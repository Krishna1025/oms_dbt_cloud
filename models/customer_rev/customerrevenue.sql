{{ config(materialized='table') }}

SELECT
    OS.CustomerID,
    CONCAT(C.FirstName, ' ', C.LastName)  AS CustomerName,
    SUM(OS.OrderCount)                     AS OrderCount,
    SUM(OS.Revenue)                        AS Revenue
FROM
    {{ ref('orders_fact') }} OS
LEFT JOIN
    {{ ref('customers_stg') }} C ON OS.CustomerID = C.CustomerID
GROUP BY
    OS.CustomerID,
    C.FirstName,
    C.LastName