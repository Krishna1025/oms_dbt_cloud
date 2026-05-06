SELECT
    OrderItemID,
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    Updated_at,
    CONVERT_TIMEZONE('UTC', current_timestamp) AS dbt_updated_at
FROM
    {{ source('landing', 'orderitems') }}